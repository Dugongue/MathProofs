# Agent 1 Literature & Ganz Tech Audit Report

**Audit Date:** 2026-12-09  
**Role:** Agent 1 (Literature & Ganz Tech Auditor)  
**Sources Audited:**
- `archive/literature_and_next_steps.md`
- `archive/source/Pasted text(3).txt`
- Live independent web verification via `search_web` against `hexagonmath.org`, `arxiv.org`, `preprints.org`, `zenodo.org`, and `github.io`.

---

## 1. Executive Verdict & Critical Corrections

1. **The "Lean-verified Ganz corpus" claim in `Pasted text(3).txt` is FALSE.**  
   Four of the five cited David Ganz papers (`2612.00484v2`, `2612.00539v1`, `2612.00619v1`, `2612.00734v1`) **do exist** on `hexagonmath.org`, **but none of them contain a Lean 4 formalization**. Their Hexagon metadata explicitly labels them as **primarily AI-generated prose texts** (Claude Fable/Opus, OpenAI Codex, Google Gemini) carrying the disclaimer: *"None of this contribution has been checked and understood by any human."* Thus they have **neither kernel verification nor human verification**.
2. **`hexagon:2612.00860v1` does NOT exist on `hexagonmath.org`.**  
   Searching `hexagonmath.org` for `2612.00860` / `2612.00860v1` returns zero results. On `arxiv.org`, `2612.00860` is an unrelated computer science paper on Korean YouTube news discussions. This entry is **NONEXISTENT / HALLUCINATED** as a Ganz math preprint.
3. **Severn's Hexagon preprints exist, but are AI-generated, unrefereed, and their Zenodo certificate DOIs could not be verified.**  
   `2610.00386`, `2610.00387`, `2610.00477`, and `2610.00393` exist on `hexagonmath.org`, authored/overseen by Benjamin Severn using autonomous LLM workflows (Claude/Codex as authors and referees). Provenance explicitly notes **no external human expert has checked the proofs** and there is **no Lean formalization**. The Zenodo DOIs listed in `literature_and_next_steps.md` (`zenodo.23549514`, `23422651`, `23422649`) returned **no matching mathematical certificate records** in web search.
4. **van Hoften–Sempliner (`hexagon:2610.00259`) is a genuine human-written preprint, unlike Ganz/Severn.**  
   Its Hexagon metadata explicitly states *"Primarily human-written text (Human understanding: all parts)"*, and it is independently corroborated on Jack Sempliner's personal webpage (`jsempliner.github.io`). However, as an October 2026 unrefereed preprint claiming the Hodge Conjecture for all CM abelian varieties, it still requires standard community refereeing—and crucially, **CM abelian varieties are 0-dimensional points in moduli and do not resolve generic non-CM Weil families**.
5. **Standard arXiv breakthroughs (Markman `2502.03415`, `2509.23079`; Floccari–Fu `2504.13607`) are VERIFIED.**  
   These establish Weil fourfolds (all discriminants) and Weil sixfolds of discriminant $-1$ (all imaginary quadratic fields), leaving **generic non-split Weil sixfolds** (discriminant $\neq -1$ modulo norms) and higher-dimensional Weil $2n$-folds ($2n \ge 8$) **genuinely open** in verified literature.
6. **Ganz tech cannot directly prove or refute the Hodge Conjecture.**  
   Even if all four existing Ganz papers were 100% verified, four structural interface gaps block the "Trojan horse / pathological realization" strategy pitched in `Pasted text(3).txt` (detailed in Section 5).

---

## 2. Master Verification Matrix

### A. David Ganz Corpus (`hexagonmath.org`)

| ID / Link | Existence | Exact Title & Claimed Results | Lean Verified? | Human Checked? | Audit Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `hexagon:2612.00484v2` | **VERIFIED EXISTS** (Dec 2026) | *Manin's bilinear conjecture and the decidability of map extension.* Claims proof of Manin's Conjecture 7.2: for any nonzero bilinear map $B\colon \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$, integer bilinear systems are c.e.-complete (2 terms/eq, $\pm 1$ coeffs, bounded pathwidth). For simply connected finite simplicial complex $Y$, first undecidable dimension of $\operatorname{EXT}(Y)$ is the degree of the first relation in $H^*(Y;\mathbb{Q})$. | **NO** | **NO** (*"None of this contribution has been checked and understood by any human"*) | **EXISTS, UNVERIFIED AI PROSE** |
| `hexagon:2612.00539v1` | **VERIFIED EXISTS** (Dec 2026) | *Undecidable connectivity by rational curves on a fixed smooth projective variety: Integer arithmetic in a single Manin $R$-equivalence class.* Claims a fixed smooth projective variety over $\mathbb{Q}$ where rational-curve chain connectivity between computed rational points is halting-equivalent (invariant over $\mathbb{C}$); single $R$-equivalence class embeds $(\mathbb{Z}, +, \cdot)$, lifting $\operatorname{Th}(\mathbb{R})$ to full second-order arithmetic; uses Bhargava–Burungale Diophantine definition of $\mathbb{Z}$ in $\mathbb{Q}$. | **NO** | **NO** | **EXISTS, UNVERIFIED AI PROSE** |
| `hexagon:2612.00619v1` (linked to `2611.01230`) | **VERIFIED EXISTS** (Dec 2026) | *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface.* Claims for any projective scheme $W$ over an infinite field, there exists a smooth hypersurface $X$ (of arbitrarily large degree) with $F_1(X) \cong W$ and universal line $W \times \mathbb{P}^1$; over $\mathbb{Q}$, matches genus-0 stable-map stacks in degrees $1,\dots,D$; line-chain connectivity on a fixed hypersurface is c.e.-complete; rational line existence on smooth hypersurfaces with a rational point is equivalent to H10 over $\mathbb{Q}$. | **NO** | **NO** | **EXISTS, UNVERIFIED AI PROSE** |
| `hexagon:2612.00734v1` | **VERIFIED EXISTS** (Dec 8, 2026) | *Polynomial equations at the top of the analytical hierarchy: entire functions, Witt vectors and sequence rings.* Claims H10 for entire functions in 2 complex variables (with $z_1, z_2, e^{2\pi i z_1}, e^{2\pi i z_2}$) and big Witt vectors of $\mathbb{Z}$ with a single Frobenius/Verschiebung operator are $\Sigma^1_1$-complete via Kleene's theorem on ill-founded recursive trees. | **NO** | **NO** | **EXISTS, UNVERIFIED AI PROSE** |
| `hexagon:2612.00860v1` | **NONEXISTENT** | Claimed in archive: *"decidability frontier, coefficient-ring sandwich, restricted unknowns and complexity."* Not found anywhere on `hexagonmath.org`. `arXiv:2612.00860` is an unrelated CS paper (*Praise Attracts, Blame Echoes: Suspected Foreign Influence in Korean News Discussions on YouTube*). | N/A | N/A | **NONEXISTENT / HALLUCINATED ID** |

---

### B. Standard arXiv & Human-Authored Hodge / Weil Literature

| ID / Link | Existence | Author(s) & Exact Title | Exact Verified Scope / Main Result | Peer-Review / Audit Status |
| :--- | :--- | :--- | :--- | :--- |
| `arXiv:2502.03415` | **VERIFIED EXISTS** | Eyal Markman — *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* | Proves algebraicity of Weil classes for **all abelian sixfolds of Weil type of discriminant $-1$** (across all imaginary quadratic fields $K$). Via Schoen's degeneration argument, implies algebraicity of Weil classes for **all abelian fourfolds of Weil type** (and hence Hodge Conjecture for abelian fourfolds). | **VERIFIED STANDARD ARXIV PREPRINT** (recognized specialist) |
| `arXiv:2509.23079` | **VERIFIED EXISTS** | Eyal Markman — *Secant sheaves on abelian $n$-folds with real multiplication and Weil classes on abelian $2n$-folds with complex multiplication* | Generalizes the secant-sheaf strategy to arbitrary CM-fields and proves algebraicity of Hodge–Weil classes on certain (split / discriminant-compatible) deformation classes of abelian $2n$-folds of Weil type. | **VERIFIED STANDARD ARXIV PREPRINT** (recognized specialist) |
| `arXiv:2504.13607` | **VERIFIED EXISTS** | Salvatore Floccari & Lie Fu — *The Hodge conjecture for Weil fourfolds with discriminant 1 via singular OG6-varieties* | Direct geometric proof of the Hodge Conjecture for Weil fourfolds of discriminant $1$ (and all their powers) via singular 6-dimensional O'Grady symplectic varieties (OG6), avoiding hyper-holomorphic bundles/generalized Kummer varieties. Also establishes Hodge & Tate conjectures for such OG6-varieties and their powers. | **VERIFIED STANDARD ARXIV PREPRINT** (recognized specialists) |
| `hexagon:2610.00259` & `jsempliner.github.io` | **VERIFIED EXISTS** | Pol van Hoften & Jack Sempliner — *The Hodge Conjecture for CM abelian varieties* (Oct 2026) | Claims rational Hodge Conjecture in every codimension for all complex abelian varieties with complex multiplication (CM) and their finite products/powers. Note: `jsempliner.github.io` confirms authorship, though `sssu.pdf` exact URL text was not directly fetched. | **HUMAN-WRITTEN PREPRINT** (*"Primarily human-written text; Human understanding: all parts"*). Very recent (Oct 2026), **not yet peer-reviewed**. |
| `arXiv:2506.13729` | **VERIFIED EXISTS** | *Algebraicity of Hodge classes on some generalized Prym varieties* | Revisits Chad Schoen's cycle construction via unramified geometric class field theory to prove algebraicity of specific Hodge classes on generalized Prym varieties. | **VERIFIED STANDARD ARXIV PREPRINT** |
| `arXiv:2609.17703` | **VERIFIED EXISTS** | Yoav Len, Sam Molcho, Navid Nabijou — *Hodge integrals on admissible covers and tautological projections of Prym classes* | Algorithm to compute tautological projections of Prym loci classes in $\mathcal{A}_g$ using a comparison formula for Hodge bundles on admissible covers. (**Not** a direct proof of new Weil classes.) | **VERIFIED STANDARD ARXIV PREPRINT** (recognized specialists) |

---

### C. Unverified AI-Generated / Unrefereed Preprints (DO NOT CITE AS PROVED)

| ID / Link | Existence | Author(s) & Title | Verification / Provenance Status | Audit Verdict |
| :--- | :--- | :--- | :--- | :--- |
| `hexagon:2610.00386` | **VERIFIED EXISTS** | Benjamin Severn — *A transfer theorem for Weil classes on Prym–Tyurin factors of Galois covers* | AI-generated / AI-refereed (Claude/Codex); no Lean; no external human expert review. | **UNVERIFIED AI PREPRINT** |
| `hexagon:2610.00387` | **VERIFIED EXISTS** | Benjamin Severn — *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$* | AI-generated / AI-refereed; relies on GAP 4.14 / SageMath scripts; no Lean; no external human expert review. | **UNVERIFIED AI PREPRINT** |
| `hexagon:2610.00477` | **VERIFIED EXISTS** | Benjamin Severn — *Weil classes on abelian sixfolds of Weil type for $\mathbb{Q}(i)$ with discriminant $-3$* | AI-generated / AI-refereed; relies on GAP/SageMath certificates; no Lean; no external human expert review. | **UNVERIFIED AI PREPRINT** |
| `hexagon:2610.00393` | **VERIFIED EXISTS** | Benjamin Severn — *Algebraicity of the $\mathrm{G}_2$-invariant tensors on Yun's exceptional motives* | Hexagon preprint by same author; unrefereed. | **UNVERIFIED AI PREPRINT** |
| `zenodo.23549514`, `23422651`, `23422649` | **UNVERIFIED / NOT FOUND** | Claimed certificate archives for Severn's papers. | Web search found **no matching mathematical Zenodo records** for these numeric IDs. | **UNVERIFIED** (must not be cited unless downloaded and independently hashed/executed) |
| `preprints.org/manuscript/202602.0462` | **VERIFIED EXISTS** | Deep Bhattacharjee — *Hodge Classes for All Abelian Varieties* | Unrefereed Preprints.org manuscript making sweeping claims (dense algebraicity on deformations, all abelian varieties, Fermat, K3 powers, Weil sixfolds). | **UNREFEREED / NON-AUTHORITATIVE** |
| `preprints.org/manuscript/202611.0672` | **VERIFIED EXISTS** | Deep Bhattacharjee — *Secant Objects for Weil Classes on Abelian Varieties* | Unrefereed Preprints.org manuscript on closing the algebraic locus via perfect complexes & semiregularity at CM points. | **UNREFEREED / NON-AUTHORITATIVE** |

---

## 3. Open Weil Cases Confirmed by Verified Literature

Filtering out unverified AI preprints (Severn) and unrefereed Preprints.org claims (Bhattacharjee), the **genuinely confirmed frontier** of the Hodge Conjecture for abelian varieties of Weil type as of December 2026 is:

### Confirmed Closed (Verified arXiv)
- **All abelian fourfolds of Weil type** (all imaginary quadratic fields $K$, all discriminants): Closed by Markman (`arXiv:2502.03415`), with an independent geometric proof for discriminant $1$ (and all powers) by Floccari–Fu (`arXiv:2504.13607`).
- **All abelian sixfolds of Weil type of discriminant $-1$** (the split case, for all imaginary quadratic fields $K$): Closed by Markman (`arXiv:2502.03415`).
- **Split / real-multiplication-compatible deformation classes of Weil $2n$-folds** over general CM fields: Partially covered by Markman (`arXiv:2509.23079`).
- **CM abelian varieties (0-dimensional moduli)**: Claimed closed by human-written preprint van Hoften–Sempliner (`hexagon:2610.00259`, Oct 2026), pending refereeing. **Crucial limitation:** CM points are isolated in moduli; proving HC at CM points does **not** deform to generic (non-CM) Weil families because algebraic cycles on CM fibers are obstructed under general Weil deformations unless they lie in a flat family over the Weil moduli space.

### Genuinely Open Targets (No Verified Proof Exists)
1. **Generic non-split abelian sixfolds of Weil type ($2n = 6$, discriminant $d \not\equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$):**
   - Concrete minimal open cases:
     - $K = \mathbb{Q}(i)$, discriminant $d = -3$ (or $d = -2, -5, -7$, etc.; note $-1$ is split, $3 \equiv 3 \pmod 4$ is not a norm in $\mathbb{Q}(i)$). *(Claimed by Severn `2610.00477`, unverified.)*
     - $K = \mathbb{Q}(\sqrt{-3})$, non-split discriminants $d = -2$ or $d = 2$ (since $2$ is not a norm in $\mathbb{Q}(\sqrt{-3})$). *(Claimed by Severn `2610.00387`, unverified.)*
     - $K = \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-5}), \mathbb{Q}(\sqrt{-7})$, non-split discriminants — **not even claimed** by Severn.
2. **Generic abelian eightfolds and higher Weil $2n$-folds ($2n \ge 8$):**
   - Open in general for non-split discriminants, and open for split discriminants outside the specific deformation classes handled by Markman (`arXiv:2509.23079`).
3. **General non-CM abelian varieties with exceptional Hodge classes** (beyond Weil type, e.g., higher-dimensional Mumford-type families).

---

## 4. Brutally Honest Mathematical Evaluation of "New Ganz Tech"

### 4.1 Legal Epistemic Status
Because **none** of Ganz's four existing Hexagon papers have been formally verified in Lean or checked by a human mathematician, **zero theorems from the Ganz corpus may be invoked as black-box dependencies** in a valid proof or refutation. Any lemma inspired by Ganz must be independently proved from scratch.

### 4.2 Structural Interface Gaps (Even Assuming All Four Papers Are 100% True)
`Pasted text(3).txt` proposes using `2612.00619v1` (realizing any projective scheme $W$ as $F_1(X)$ on a smooth hypersurface $X$) + `2612.00539v1` (undecidability of rational-curve chains over $\mathbb{C}$) as a "Trojan horse" to construct a counterexample to the Hodge Conjecture or prove independence from ZFC. **This proposal fails at four exact mathematical interfaces:**

1. **Interface Gap 1 — Lefschetz Hyperplane & Already-Algebraic Fano Classes (`2612.00619v1`):**
   - For a smooth hypersurface $X \subset \mathbb{P}^{N+1}$, the Lefschetz hyperplane theorem forces $H^{2p}(X, \mathbb{Q}) = \mathbb{Q} \cdot h^p$ for all $2p \neq N$. The **only** potentially non-trivial rational Hodge classes live in middle cohomology $H^N(X, \mathbb{Q})$ ($N = 2m$ even).
   - Realizing a pathological/undecidable projective scheme $W$ as the Fano scheme of lines $F_1(X)$ controls **1-cycles** (lines), not middle-dimensional $m$-cycles.
   - More fatally: every irreducible component (or subvariety) of $W = F_1(X)$ is **already an algebraic subvariety**. Pushing forward cycles via the universal line $W \times \mathbb{P}^1 \to X$ only produces classes that are **manifestly algebraic**. Encoding singularities, nonreducedness, or undecidable incidence into $F_1(X)$ cannot conjure a *non-algebraic* Hodge class.

2. **Interface Gap 2 — Fixed-Host Cohomology Compression (`2612.00539v1`):**
   - On any *fixed* smooth projective variety $X$, $\operatorname{Hdg}^{2p}(X, \mathbb{Q}) = H^{2p}(X, \mathbb{Q}) \cap H^{p,p}(X)$ and $\operatorname{Alg}^{2p}(X, \mathbb{Q})$ are **finite-dimensional $\mathbb{Q}$-vector spaces**.
   - Therefore, membership in $\operatorname{Alg}^{2p}(X, \mathbb{Q})$ on a fixed host $X$ is **nonuniformly decidable** (finite linear algebra once a basis is fixed).
   - Ganz's fixed-host undecidability (`2612.00539v1`) relies on an **unbounded witness space** (chains of rational curves of arbitrarily high degree/length connecting varying input points $p_n, q_n$). Cohomology $H^{2p}(X, \mathbb{Q})$ quotients out rational and homological equivalence and compresses the entire witness space into a finite-dimensional vector space, destroying Turing universality on a fixed host.

3. **Interface Gap 3 — Circularity of a "Persistent-Hodge Halting Compiler":**
   - Suppose one varies the variety $(X_e, \alpha_e)$ over Turing machine indices $e$ to try to build a compiler where $\alpha_e \in \operatorname{Hdg}^{2p}(X_e, \mathbb{Q})$ is algebraic $\iff e$ halts.
   - If the Hodge Conjecture is **true**, every $\alpha_e$ is algebraic regardless of whether $e$ halts — so no negative instances exist and the compiler cannot exist.
   - Conversely, proving that even a **single** non-halting $e$ yields a non-algebraic $\alpha_e$ already *is* a refutation of the Hodge Conjecture. Ganz's reductions provide **no cohomological or transcendental obstruction** capable of certifying that a rational Hodge class is non-algebraic.
   - Similarly, proving that *computing* an algebraic cycle (or bounding its degree) for a given Hodge class is undecidable would at most refute *effective / bounded-degree* Hodge, not the classical existential Hodge Conjecture.

4. **Interface Gap 4 — Integral Bilinear Systems & Analytical-Hierarchy Rings (`2612.00484v2`, `2612.00734v1`):**
   - `2612.00484v2` (Manin's bilinear conjecture) operates over **$\mathbb{Z}$** (where integrality turns bilinear systems into Diophantine problems). The **rational** Hodge Conjecture is over **$\mathbb{Q}$**, where linear spans of products in fixed cohomology rings reduce to linear algebra over $\mathbb{Q}$, not integer bilinear Diophantine systems.
   - `2612.00734v1` ($\Sigma^1_1$-completeness over entire functions, Witt vectors, and sequence rings) concerns infinite-dimensional rings with transcendental/shift operators; it has no direct functorial bridge to finite-dimensional algebraic cycle spaces on smooth projective varieties.

### 4.3 What Ganz-Style Ideas *Can* Legitimately Contribute
While Ganz tech cannot prove or refute the classical rational Hodge Conjecture on its own, its conceptual framework can legally inform three **secondary / tangential** directions (each requiring independent proof):
1. **Effective / Reverse-Mathematics Complexity of Hodge:** Studying whether uniform cycle-finding algorithms or effective degree bounds for algebraic cycles representing Hodge classes over $\overline{\mathbb{Q}}$ are uncomputable, or calibrating coded arithmetic reversals over $\mathrm{RCA}_0$.
2. **Integral Hodge Conjecture / $CH_0$ / $R$-Equivalence:** Because `2612.00484v2` is over $\mathbb{Z}$ and `2612.00539v1` is about $R$-equivalence (rational connectivity, directly tied to $CH_0$ and Chow groups rather than cohomology), Ganz-style constructions naturally interface with **integral** cycle obstructions (torsion classes, Atiyah–Hirzebruch / Kollár / Voisin phenomena) or **Chow-group undecidability**, NOT rational cohomology.
3. **Hypersurface Realization as a Geometric Testbed:** If `2612.00619v1` were independently proved, realizing prescribed singular/nonreduced schemes as $F_1(X)$ could serve as an auxiliary construction for Abel–Jacobi / degeneration experiments — though it is the wrong geometric host for abelian varieties of Weil type.

---

## 5. Recommendations for the 4-Agent Team

1. **Drop any reliance on Ganz papers as black boxes** and reject the "Trojan horse hypersurface refutation" of the rational Hodge Conjecture — it is mathematically blocked by Interface Gaps 1–3.
2. **Do not cite Severn (`2610.00386/387/477`) or Bhattacharjee (`202602.0462`, `202611.0672`) as established results.** Treat non-split Weil sixfolds (e.g., $K = \mathbb{Q}(i), d = -3$ or $K = \mathbb{Q}(\sqrt{-2}), d = -3$) as genuinely open.
3. **Anchor positive geometric work on verified arXiv foundations:** Markman (`2502.03415`, `2509.23079`), Floccari–Fu (`2504.13607`), and Schoen/Prym constructions (`2506.13729`).
4. **If auditing van Hoften–Sempliner (`2610.00259`)**, remember that CM Hodge is a 0-dimensional locus; the real frontier is constructing algebraic cycles (or derived/secant sheaves) that vary across a positive-dimensional non-split Weil family.
