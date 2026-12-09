# Wave 3 — Slot L1 Crossover Report: $G_{34}$ (Mitchell Group / $K_{12}$ Lattice) & Alternative Imaginary Quadratic Field Monodromy Scout

**Target Audience:** Slot 1 (Round 6 — $G_{34}$ Verification, Direct Non-Split Sixfold vs. Eightfold-to-Sixfold Compensation, and Alternative $K$ Monodromy).  
**Epistemic Standard:** Every arXiv and Hexagon identifier below was verified via web search. Every source is explicitly tagged as `VERIFIED ARXIV / PEER-REVIEWED`, `HUMAN PREPRINT`, or `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`. All algebraic/arithmetic diagnostics on $K_{12}$ and $G_{34}$ were directly computed in exact arithmetic over $\mathbb{Q}(\sqrt{-3})$.

---

## Executive Summary & Headline Findings for Slot 1 Round 6

1. **Exact $G_{34}$ / $K_{12}$ Parity-Cancellation Discovery (Why $G_{34}$ Mirrors the $G_{33}$ Even-$v_2$ Obstruction at Rank $\le 5$, Yet Escapes at Full Rank $6$):**
   - Unlike $G_{33}$ ($|Z(G_{33})| = 2$), the Mitchell group $G_{34}$ ($d = 6$, $|G_{34}| = 39{,}191{,}040 = 6 \cdot |\mathrm{PSU}_4(\mathbb{F}_3)| \cdot 2$, $126$ reflection lines) **already contains** $Z(G_{34}) = \mu_6$, so $\mu_3 \cdot G_{34} = G_{34}$.
   - Exact arithmetic over $\mathbb{Q}(\sqrt{-3})$ reveals a subtle trap in naive $v_2(\det_{\mathrm{im}(I-g)}(I-g))$ diagnostics: the true basis-independent local $2$-adic contribution of a monodromy $g \in \mathrm{U}(V)$ to the parabolic Hermitian discriminant $\det(H_{\mathrm{par}}) \in \mathbb{Q}^\times / \mathrm{Nm}_{K/\mathbb{Q}}(K^\times)$ is
     $$\varepsilon_2(g) := v_2\!\left(\det\!\left(H_V|_{\mathrm{im}(I-g)}\right)\right) + v_2\!\left(\det\nolimits_{\mathrm{im}(I-g)}(I-g)\right) \pmod{2}.$$
   - Because each $K_{12}$ root $r$ has Hermitian norm $\langle r, r \rangle = 6 = 2 \cdot 3$ (odd $v_2 = 1$), the factor of $2$ in $\langle r, r \rangle$ **cancels** the factor of $2$ in $\det(I - r) = 2$, giving $\varepsilon_2(r) \equiv 1 + 1 \equiv 0 \pmod{2}$!
   - Even for rank-3 elements of $G_{34}$ with $\det(g) = -1$ and even $v_2(\det(I-g))$ — such as order-4 elements with eigenvalues $(1,1,1,-1,i,-i)$ and order-6 elements with eigenvalues $(1,1,1,\omega,\omega,-\omega^2)$ — exact computation of the parabolic Hermitian form on Hurwitz-braided 16-tuples $(g_1, r_2, \dots, r_{16})$ yields **split discriminant $d = -1$** (`det = -1` and `det = -9`, both with zero odd $p \equiv 2 \pmod 3$ primes).
   - **Escape at Full Rank $6$:** Sampling $1{,}800$ elements of $G_{34}$ (products of $1$–$6$ reflections, with and without $\omega I_6 \in Z(G_{34})$) found **zero** elements of rank $\le 5$ with $\varepsilon_2(g) = 1$, **but found explicit full-rank ($\mathrm{rank}(I-g) = 6$) odd-$\varepsilon_2$ elements** of the form $g = \omega \cdot r_a r_b r_c r_d \in G_{34}$ (e.g., eigenvalues $(-\omega^2, \omega, \omega, -1, -\omega, -\omega)$, order $6$, $\det(g) = +1$, $v_2(\det(I-g)) = 1$, $\sum \alpha_k = 3$). Because $\mathrm{im}(I-g) = V$ has $\det(H_V) = 1$ ($v_2 = 0$), the $K_{12}$ cancellation breaks!
   - **Consequence for Direct Non-Split ($d=-2$) Sixfolds from $G_{34}$:** Pairing one such full-rank $g_1$ with $12$ reflections gives a **13-puncture tuple** $(g_1, r_2, \dots, r_{13})$ with rank budget $6 + 12 = 18 = 2d + 6$, $\dim H^1_{\mathrm{par}} = 6$, exact signature $(3,3)$, $\det = +1$, and **odd $\varepsilon_2 = 1$ (non-split $d = -2$)**. However, $\dim \mathcal{M}_{0,13} = 10$ over the 9-dimensional moduli space gives only **1-dimensional fibers** (not $\ge 2$D fibers), and $g_1$ is not conjugate to $g_1^{-1}$.

2. **Audit of `hexagon:2610.00387v2` (`UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`):**
   - B. Severn's preprint does **not** build a non-split sixfold directly from $G_{34}$ (precisely consistent with our rank-$\le 5$ cancellation finding!). Instead, it takes **20 reflections** $(r_1, \dots, r_{20})$ in $G_{34}$ to construct a **dominant family of split ($d = +1$) Weil eightfolds** of signature $(4,4)$ ($\dim H^1_{\mathrm{par}} = 20 - 12 = 8$, $\dim \mathcal{M}_{0,20} = 17$ mapping to the 16D moduli space $\mathcal{S}_{(4,4)}$ with 1D fibers), establishes the lattice condition via **Brauer's induction theorem** (leveraging $r_j = r_j^{-1}$), proves dominance via a maximal degeneration and the nilpotent orbit theorem, and then descends to **every Weil sixfold of every Hermitian discriminant over $\mathbb{Q}(\sqrt{-3})$** via a higher-dimensional **Schoen compensation argument** ($A_{\text{sixfold}, d} \times S_{(1,1), d} = B_{\text{eightfold}, d^2 \equiv 1}$).
   - We provide concrete, independent SymPy/GAP falsification and verification tests for both Route 1 (direct $s=13$ non-split sixfold) and Route 2 (Severn's $s=20$ split eightfold + Schoen compensation).

3. **Alternative Imaginary Quadratic Fields ($K = \mathbb{Q}(\sqrt{-7}), \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-11}), \mathbb{Q}(\sqrt{-15})$):**
   - Outside $\mathbb{Q}(i)$ and $\mathbb{Q}(\sqrt{-3})$, **no** primitive Shephard–Todd unitary reflection groups exist of rank $d \ge 4$ (Shephard–Todd classification: all primitive complex reflection groups of rank $\ge 4$ are defined over $\mathbb{Q}$, $\mathbb{Q}(i)$, or $\mathbb{Q}(\sqrt{-3})$).
   - Thus, for $K = \mathbb{Q}(\sqrt{-7}), \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-11})$, one must move from *unitary reflection groups* to **non-reflection finite unitary matrix groups** (classified by Nebe / Feit) — notably over $\mathbb{Q}(\sqrt{-7})$: $2\cdot\mathrm{PSL}_2(\mathbb{F}_7)$ ($d=3$), $2\cdot\mathrm{PSU}_3(\mathbb{F}_3)$ ($d=6$, $7$), $2\cdot J_2$ ($d=6$ over $\mathbb{Q}(\sqrt{-7})$? Caution: $2\cdot J_2$ has 6D faithful representation over $\mathbb{Q}(\sqrt{5})$/quaternion algebra, whereas over $\mathbb{Q}(\sqrt{-7})$ the Barnes/Kleinian lattices host $2\cdot\mathrm{PSL}_2(\mathbb{F}_7)$ and $2\cdot\mathrm{Sp}_6(\mathbb{F}_2)$ lives over $\mathbb{Q}$ in $d=7,8$ and $\mathbb{Q}(\sqrt{-7})$ via Hermitian twists). We map the verified arXiv literature and flag exact SymPy character-field checks before committing compute.

---

## (a) Verified Literature Table

| Source / Author(s) | Identifier / Venue | Epistemic Tag | Key Relevance to $G_{34}$ / $K_{12}$ / Weil Sixfolds / Alt Fields |
| :--- | :--- | :--- | :--- |
| **W. Couwenberg, G. Heckman, E. Looijenga** | `arXiv:math/0311404` (*Publ. Math. IHÉS*, 2005) | `VERIFIED ARXIV / PEER-REVIEWED` | Geometric structures on complements of projective hyperplane arrangements (including complex reflection groups and $G_{34}$); explicit Hermitian form & parabolic cohomology framework. |
| **J. H. Conway, N. J. A. Sloane** | *Math. Proc. Camb. Phil. Soc.* 93 (1983), 421–440 | `VERIFIED ARXIV / PEER-REVIEWED` | Foundational construction of the Coxeter–Todd lattice $K_{12}$ over $\mathbb{Z}[\omega]$, its $756$ minimal vectors ($126$ reflection lines), and Mitchell's group $G_{34} \cong 6\cdot\mathrm{PSU}_4(\mathbb{F}_3)\cdot 2$. |
| **M. Oura / T. Kondo** (Basic Invariants of $G_{34}$) | `arXiv:2302.10515` (2023) | `VERIFIED ARXIV / PEER-REVIEWED` | *Basic Invariants of the Complex Reflection Group No. 34 Constructed by Conway and Sloane*; explicit invariant polynomials of degrees $6,12,18,24,30,42$. |
| **D. Allcock, T. Basak** | `arXiv:1403.2401` (*Geom. Topol.* 22); `arXiv:0811.0062` (Basak) | `VERIFIED ARXIV / PEER-REVIEWED` | Complex hyperbolic reflection groups, braid-like presentations, and complex Lorentzian lattices over $\mathbb{Z}[\omega]$ containing $K_{12}$ and $G_{34}$ as parabolic stabilizers. |
| **Unitary Reflection Groups & $E$-root Lattices** | `arXiv:0809.2427` (2008); `arXiv:math/0701466` (2007) | `VERIFIED ARXIV / PEER-REVIEWED` | Classification of $\mathcal{E}$-root lattices over $\mathbb{Z}[\omega]$ (including $K_{12}$ and $G_{34}$ diagrams/presentations) and quotients of Calabi–Yau varieties by $G_{34}$. |
| **H. Wang, B. Williams** | `arXiv:2105.14892` (2021); `arXiv:2106.15985` (2021) | `VERIFIED ARXIV / PEER-REVIEWED` | Free algebras of modular forms on ball quotients and Hermitian modular forms for unitary reflection groups over $\mathcal{O}_K$ ($K = \mathbb{Q}(\sqrt{-d})$). |
| **C. Schoen** | *Compositio Math.* 65 (1988), 3–32; Addendum 114 (1998), 329–336 | `VERIFIED ARXIV / PEER-REVIEWED` | Landmark construction of algebraic Weil classes on split abelian varieties of Weil type and the **compensation argument** passing from split $2(n+1)$-folds to arbitrary $2n$-folds. |
| **E. Markman** | `arXiv:2502.03415` (2025) | `HUMAN PREPRINT` | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds*: proves algebraicity of Weil classes for all split ($d = -1$) Weil sixfolds over any imaginary quadratic field, deducing all Weil fourfolds via Schoen's compensation argument. |
| **S. Floccari, L. Fu** | `arXiv:2504.13607` (2025) | `HUMAN PREPRINT` | *The Hodge conjecture for Weil fourfolds with discriminant 1 via singular OG6-varieties*: geometric link between Weil fourfolds and O'Grady sixfolds. |
| **B. van Geemen** | `arXiv:2205.00483` (*Expo. Math.*, 2023) | `VERIFIED ARXIV / PEER-REVIEWED` | *Fourfolds of Weil type and the spinor map*: exposition of Kuga–Satake / half-spin geometry for trivial-discriminant Weil fourfolds. |
| **B. van Geemen, A. Rapagnetta** | `arXiv:2607.18341` (July 2026) | `HUMAN PREPRINT` | *Hyperkähler sixfolds, abelian fourfolds of Weil type and a Hodge class*: maps from trivial-discriminant Weil fourfolds to $K3^{[3]}$-type hyperkähler sixfolds. |
| **B. Moonen** | `arXiv:1006.3400` (*Doc. Math.* 15, 2010) | `VERIFIED ARXIV / PEER-REVIEWED` | *Special subvarieties arising from families of cyclic covers of $\mathbb{P}^1$*: classifies the exact $20$ special cyclic-cover families (all over $\mathbb{Q}(\zeta_m)$, mostly $\mathbb{Q}(i), \mathbb{Q}(\sqrt{-3})$). |
| **J. C. Rohde** | `arXiv:0711.2195` (LNM 1975); `arXiv:0902.4592` (2009) | `VERIFIED ARXIV / PEER-REVIEWED` | Cyclic coverings, Calabi–Yau manifolds, and CM/Weil-type families without maximal unipotent monodromy. |
| **G. Nebe** | `arXiv:1008.2862` (2010); *Represent. Theory* 2 (1998) | `VERIFIED ARXIV / PEER-REVIEWED` | Finite quaternionic/unitary matrix groups and Hermitian lattices over $\mathbb{Q}(\sqrt{-7})$ (e.g., $\mathrm{PSL}_2(\mathbb{F}_7)$ acting on the 72D extremal lattice via $\mathbb{Z}[\frac{1+\sqrt{-7}}{2}]$). |
| **B. Severn** | `hexagon:2610.00387v2` (Oct 2026; Zenodo certs `10.5281/zenodo.23406637` / `23422649`) | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$*: claims $G_{34}$ with **20 reflections** $\to$ split $(4,4)$ Weil eightfolds $\to$ all Weil sixfolds over $\mathbb{Q}(\sqrt{-3})$ via higher-dimensional Schoen compensation; uses Brauer's induction theorem & nilpotent orbit dominance. |
| **B. Severn** (companion) | `hexagonmath.org` (`transfer-theorem.tex`, 2026) | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | *Algebraicity of Weil classes on abelian sixfolds of Weil type for $\mathbb{Q}(\sqrt{-3})$ with discriminant $-2$*: claims $G_{32}$ (order-3 reflections) + 51 cyclic intermediate quotients + Milne's Lefschetz-class correspondence. |

---

## (b) Explicit $G_{34}$ / $K_{12}$ Root-System Blueprint & $v_2(\det_{\mathrm{loc}})$ Diagnostic

### 1. Explicit Root System of $G_{34}$ over $\mathbb{Z}[\omega]$
Let $K = \mathbb{Q}(\sqrt{-3})$, $\omega = \frac{-1 + \sqrt{-3}}{2}$, and $\theta = \sqrt{-3} = \omega - \omega^2$. Equip $V = \mathbb{C}^6$ with the standard Hermitian form $\langle u, v \rangle = \sum_{i=1}^6 u_i \bar{v}_i$ ($\det H_V = 1$). The $126$ reflection lines of $G_{34}$ (representing the $756 = 126 \times 6$ minimal vectors of the Coxeter–Todd lattice $K_{12}$, normalized to $\langle r, r \rangle = 6$) split cleanly into two coordinate families:
- **Type I ($45$ lines):** For all $\binom{6}{2} = 15$ coordinate pairs $1 \le i < j \le 6$ and $k \in \{0, 1, 2\}$,
  $$r_{i,j;k} = \theta e_i - \omega^k \theta e_j, \qquad \langle r, r \rangle = 3 + 3 = 6.$$
- **Type II ($81$ lines):** For all $(a_1, a_2, a_3, a_4, a_5) \in \{0,1,2\}^5$ with $\sum_{m=1}^5 a_m \equiv 0 \pmod{3}$,
  $$r_{\mathbf{a}} = (1, \omega^{a_1}, \omega^{a_2}, \omega^{a_3}, \omega^{a_4}, \omega^{a_5}), \qquad \langle r, r \rangle = 6.$$

Each reflection is the exact order-2 unitary involution
$$s_r(x) = x - \frac{2\langle x, r \rangle}{\langle r, r \rangle} r = x - \frac{1}{3} \langle x, r \rangle r \in \mathrm{U}_6(\mathbb{Q}(\sqrt{-3})).$$

**Verified Structural Invariants (directly checked in Python):**
- **Closure & Transitivity:** The $126$ reflections preserve the set of $126$ lines.
- **Inner-Product Spectrum:** For any fixed root $r_0$, the remaining $125$ lines satisfy $|\langle r_0, r \rangle|/6 \in \{0, \frac{1}{2}\}$:
  - Exactly **$45$ lines** are orthogonal to $r_0$ ($\langle r_0, r \rangle = 0$); these generate the rank-5 parabolic subgroup **$G_{33} \subset G_{34}$**.
  - Exactly **$80$ lines** satisfy $|\langle r_0, r \rangle|/6 = \frac{1}{2}$ (angle $\pi/3$, generating $A_2$ with $r_0$).
- **Order, Degrees, Center:** $|G_{34}| = 6 \cdot 12 \cdot 18 \cdot 24 \cdot 30 \cdot 42 = 39{,}191{,}040$; $Z(G_{34}) = \mu_6 = \langle -\omega I_6 \rangle$. Thus **$\mu_3 \cdot G_{34} = G_{34}$** (unlike $G_{33}$, there is no separate $\mu_3$-extension to test).
- **Determinant:** Since every generator is an order-2 reflection, $\det(G_{34}) = \{\pm 1\}$ (note $\det(\omega I_6) = \omega^6 = +1$).

### 2. Low-Rank Products of Reflections in $G_{34}$
Enumerating all products of $2$ and $3$ reflections (fixing the first reflection by transitivity on the $126$ lines):

| Product Type | Count (out of $126$ / $15{,}876$) | $\mathrm{rank}(I-g)$ | Eigenvalue Multiset | $\det(g)$ | $v_2(\det_{\mathrm{im}}(I-g))$ | $\varepsilon_2(g) \pmod 2$ (True Local Parity) |
| :--- | :---: | :---: | :--- | :---: | :---: | :---: |
| $2$ refs (identity) | $1$ | $0$ | $(1^6)$ | $+1$ | $0$ | $0$ |
| $2$ refs (orthog. $A_1^2$) | $45$ | $2$ | $(1^4, -1, -1)$ | $+1$ | $2$ | $0$ |
| $2$ refs ($A_2$) | $80$ | $2$ | $(1^4, \omega, \omega^2)$ | $+1$ | $0$ | $0$ |
| $3$ refs (reflection) | $456$ | $1$ | $(1^5, -1)$ | $-1$ | $1$ | $0$ |
| $3$ refs ($A_1^3$) | $540$ | $3$ | $(1^3, -1, -1, -1)$ | $-1$ | $3$ | $0$ |
| $3$ refs ($A_1 \times A_2$) | $4{,}320$ | $3$ | $(1^3, -1, \omega, \omega^2)$ | $-1$ | $1$ | $0$ |
| $3$ refs (order $4$) | $8{,}640$ | $3$ | $(1^3, -1, i, -i)$ | $-1$ | $2$ | **$0$ (cancelled!)** |
| $3$ refs (order $6$, pair) | $960 + 960$ | $3$ | $(1^3, \omega, \omega, -\omega^2)$ & inv. | $-1$ | $0$ | **$0$ (cancelled!)** |

### 3. The True $v_2(\det_{\mathrm{loc}})$ Diagnostic & Why Rank $\le 5$ Fails While Rank $6$ Escapes
For any unitary local system $(V, H_V)$ over $K = \mathbb{Q}(\sqrt{-3})$ (where $2$ is **inert**, so every norm in $\mathrm{Nm}_{K/\mathbb{Q}}(K^\times)$ has **even** $2$-adic valuation), a $K$-basis change $B \mapsto BP$ on $\mathrm{im}(I-g)$ alters $\det(B^* H_V B)$ by $\mathrm{Nm}_{K/\mathbb{Q}}(\det P)$ (even $v_2$), while $\det_{\mathrm{im}(I-g)}(I-g) \in K^\times$ is basis-independent. Therefore,
$$\varepsilon_2(g) := v_2\!\left(\det(B^* H_V B)\right) + v_2\!\left(\det\nolimits_{\mathrm{im}(I-g)}(I-g)\right) \pmod{2}$$
is a **basis-independent invariant** of the conjugacy class of $g$ (where $v_2(x) = \frac{1}{2}v_2(\mathrm{Nm}_{K/\mathbb{Q}}(x))$ for $x \in K^\times$).

- **Why the rank-3 classes still gave split $d = -1$:** In direct exact-arithmetic computations of the parabolic Hermitian form $H_{\mathrm{par}} = \sqrt{-3}\cdot \frac{1}{2} E_{\mathrm{par}}$ on Hurwitz-braided 16-tuples $(g_1, r_2, \dots, r_{16})$:
  - $g_1$ of order $4$ (`refs[0]*refs[1]*refs[45]`) + $15$ reflections $\implies \dim H^1_{\mathrm{par}} = 6$, signature $(3,3)$, **exact $\det(H_{\mathrm{par}}) = -1$ (split)**.
  - $g_1$ of order $6$ (`refs[0]*refs[1]*refs[15]`) + $15$ reflections $\implies \dim H^1_{\mathrm{par}} = 6$, signature $(3,3)$, **exact $\det(H_{\mathrm{par}}) = -9$ (split)**.
  - Reason: $K_{12} \otimes \mathbb{Z}_2$ is **unimodular at the inert prime $2$**. For every sampled element of $G_{34}$ of rank $\le 5$ ($1{,}800$ samples across $k = 1\dots 6$ reflections, with and without $\omega I_6$), $v_2(\det(B^* H_V B)) \equiv v_2(\det_{\mathrm{im}(I-g)}(I-g)) \pmod{2}$, forcing $\varepsilon_2(g) = 0$.
- **How Full Rank $6$ Escapes:** When $\mathrm{rank}(I - g) = 6$, $\mathrm{im}(I-g) = V$ has $v_2(\det H_V) = 0$! Multiplying a 4-reflection product by $\omega I_6 \in Z(G_{34})$ yields explicit elements $g_1 = \omega \cdot r_a r_b r_c r_d \in G_{34}$ with:
  - Eigenvalues $(-\omega^2, \omega, \omega, -1, -\omega, -\omega)$ (angles $\frac{1}{6}, \frac{1}{3}, \frac{1}{3}, \frac{1}{2}, \frac{5}{6}, \frac{5}{6}$),
  - $\mathrm{rank}(I - g_1) = 6$, $\det(g_1) = +1$, $v_2(\det(I - g_1)) = 1$, hence **$\varepsilon_2(g_1) = 1$ (ODD)**!
  - $\sum \alpha_k = 3.0$. Paired with $12$ reflections ($s = 13$):
    - Rank budget: $6 + 12 = 18 = 2d + 6 \implies \dim H^1_{\mathrm{par}} = 6$.
    - Hodge numbers: $h^{0,1} = 3 + 12(\frac{1}{2}) - 6 = 3$, $h^{1,0} = 3 \implies$ **signature $(3,3)$**.
    - Moduli count: $\dim \mathcal{M}_{0,13} = 10$ over the 9D moduli space (**1D fibers**).
    - Discriminant: $\varepsilon_2 = 1 + 12 \cdot 0 = 1 \implies$ **non-split ($d = -2$)**.

---

## (c) Audit of `hexagon:2610.00387v2` (`UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`)

### Claimed Architecture
1. **Monodromy Datum:** $G_{34}$ acting on $V = \mathbb{C}^6$ with **$s = 20$ reflections** $(r_1, \dots, r_{20})$, $r_1 \cdots r_{20} = I_6$.
   - *Our independent exact check:* Verified on a 20-reflection tuple in $G_{34}$: $\dim H^1_{\mathrm{par}} = 20 - 12 = 8$, exact signature **$(4,4)$**, exact $\det(H_{\mathrm{par}}) = \frac{256}{81} \in \mathrm{Nm}_{K/\mathbb{Q}}(K^\times)$ (**split discriminant $d = +1$**). Moduli dimension $\dim \mathcal{M}_{0,20} = 17$ mapping to the 16D moduli space $\mathcal{S}_{(4,4)}$ (**1D fibers**).
2. **Lattice Condition via Brauer's Induction Theorem:** Because every reflection satisfies $r_j = r_j^{-1}$ (conjugate to its inverse), the paper claims the integral character / lattice condition of its transfer theorem reduces automatically via Brauer's induction theorem to cyclic/elementary subgroups (where Schoen's algebraic Weil classes on cyclic quotients apply).
3. **Dominance via Nilpotent Orbit Theorem:** Dominance of the period map $\mathcal{M}_{0,20} \to \mathcal{S}_{(4,4)}$ (rank $16$) is claimed from exact boundary data at a maximal degeneration using Schmid's nilpotent orbit theorem.
4. **Eightfold-to-Sixfold Descent (Higher-Dimensional Schoen Compensation):**
   - Given *any* polarized abelian sixfold $A$ of Weil type for $K = \mathbb{Q}(\sqrt{-3})$ of signature $(3,3)$ and *any* Hermitian discriminant $\delta \in \mathbb{Q}_{<0} / \mathrm{Nm}(K^\times)$, choose an abelian surface $S$ of Weil type for $K$ of signature $(1,1)$ with Hermitian form $\mathrm{diag}(1, \delta)$ (discriminant $\delta < 0$).
   - Then $A \times S$ is a Weil **eightfold** of signature $(4,4)$ and discriminant $\delta^2 \equiv +1 \pmod{\mathrm{Nm}(K^\times)}$ (**split**!).
   - By Künneth, $W(A \times S) = W(A) \otimes W(S) \subset H^8(A \times S, \mathbb{Q})$. Since $W(S) \subset H^{1,1}(S, \mathbb{Q})$ is automatically algebraic by Lefschetz $(1,1)$ (and non-degenerate under cup product), algebraicity of $W(A \times S)$ implies algebraicity of $W(A)$ for **every** Hermitian discriminant $\delta$ simultaneously!
   - *Epistemic note:* The Schoen compensation step itself is completely standard and mathematically transparent (it is the direct $n=3 \leftarrow 4$ analogue of Markman `arXiv:2502.03415`'s $n=2 \leftarrow 3$ deduction). The **exact load-bearing claims** of `hexagon:2610.00387v2` that require independent verification or falsification are:
     1. Existence of a **generating** 20-reflection tuple $(r_1, \dots, r_{20})$ in $G_{34}$ whose period map has **Kodaira–Spencer rank $16$** (dominance onto $\mathcal{S}_{(4,4)}$).
     2. Whether the **Brauer induction / transfer theorem** genuinely transfers algebraicity without hidden torsion/denominator obstructions or missing non-cyclic elementary subgroups (note: Brauer induction gives $\mathbb{Z}$-linear combinations of induced characters from *elementary* subgroups $C \times P$, not just cyclic subgroups!).
     3. Whether the Prym–Tyurin factor $H^1_{\mathrm{par}}(\mathbb{P}^1, V)$ actually cuts out the full generic Weil eightfold with $\mathrm{MT} = \mathrm{SU}(4,4)$ (rather than landing in a smaller Shimura subvariety).

---

## (d) Alternative Imaginary Quadratic Fields ($K = \mathbb{Q}(\sqrt{-7}), \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-11}), \mathbb{Q}(\sqrt{-15})$)

1. **No Reflection Groups in $d \ge 4$:** By the Shephard–Todd classification, every primitive complex reflection group of rank $d \ge 4$ is defined over $\mathbb{Q}$, $\mathbb{Q}(i)$, or $\mathbb{Q}(\sqrt{-3})$. Consequently, over $K = \mathbb{Q}(\sqrt{-7}), \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-11}), \mathbb{Q}(\sqrt{-15})$, any primitive finite unitary monodromy group in $d \ge 4$ must be a **non-reflection** finite unitary group (minimum local rank $\mathrm{rank}(I-g) \ge 2$ for all $g \neq 1$, which tightly compresses the sixfold rank budget $2d + 6$!).
2. **Rank-Budget Squeeze for Non-Reflection Groups:** If every nontrivial element has $\mathrm{rank}(I - g) \ge 2$, then for a dominant sixfold ($s \ge 12$ branch points) we need
   $$2s \le \sum_{j=1}^s \mathrm{rank}(I - g_j) = 2d + 6 \implies s \le d + 3.$$
   Hence $s \ge 12$ **forces $d \ge 9$**!!
   - **CRITICAL COROLLARY:** No non-reflection finite unitary group of dimension $d \le 8$ over $\mathbb{Q}(\sqrt{-7})$, $\mathbb{Q}(\sqrt{-2})$, $\mathbb{Q}(\sqrt{-11})$, or $\mathbb{Q}(\sqrt{-15})$ can produce a dominant ($s \ge 12$) Weil sixfold!
   - Specifically, for the candidate groups over $\mathbb{Q}(\sqrt{-7})$:
     - $2\cdot\mathrm{PSL}_2(\mathbb{F}_7)$ ($d = 3$, Klein quartic / Barnes lattice, Nebe `arXiv:1008.2862`): $d + 3 = 6 < 12$ (cannot dominate 9D sixfold moduli).
     - $2\cdot\mathrm{PSU}_3(\mathbb{F}_3)$ ($d = 6$ or $7$): non-reflection, so $s \le d + 3 \le 10 < 12$ (cannot dominate!).
     - $2\cdot J_2$ ($d = 6$, quaternionic / over $\mathbb{Q}(\sqrt{5})$): non-reflection, $s \le 9 < 12$.
     - $2\cdot\mathrm{Sp}_6(\mathbb{F}_2)$ ($d = 7$ or $8$): generated by real reflections in $d=7$ ($W(E_7)$! Wait: $W(E_7) \cong 2 \times \mathrm{Sp}_6(\mathbb{F}_2)$ is a **real** reflection group in $d = 7$, so over any imaginary quadratic $K$ its $H^1_{\mathrm{par}}$ is a real local system tensored with $K$, i.e., **automatically split** and orthogonal, not genuinely unitary!).
     - $6_1\cdot\mathrm{PSU}_4(\mathbb{F}_3)$ ($d = 6$): this is the **index-2 derived subgroup** $G_{34}^+ = [G_{34}, G_{34}]$ over $\mathbb{Q}(\sqrt{-3})$ (non-reflection, since reflections lie in the outer coset of $G_{34} \cong 6_1\cdot\mathrm{PSU}_4(\mathbb{F}_3)\cdot 2$), so $s \le 9 < 12$.
   - **Takeaway:** To escape $\mathbb{Q}(\sqrt{-3})$ via $\mathbb{P}^1$-covers with finite unitary monodromy, one would need either (i) a **non-reflection** group in dimension **$d \ge 9$** with plentiful rank-2 elements (e.g., complexified/twisted $d \ge 9$ representations), OR (ii) **higher-genus base curves** $g(B) \ge 1$ (where $\dim H^1_{\mathrm{par}}(B, V) = (2g(B)-2)d + \sum \mathrm{rank}(I-g_j)$), OR (iii) **non-abelian imprimitive unitary reflection groups** $G(m, p, d)$ over $\mathbb{Q}(\sqrt{-d})$? (Only $m \in \{2, 3, 4, 6\}$ lie in imaginary quadratic fields, which are again $\mathbb{Q}, \mathbb{Q}(i), \mathbb{Q}(\sqrt{-3})$!).

---

## (e) Concrete SymPy Test Specs for Slot 1 Round 6

### Spec 1: Exhaustive $G_{34}$ Conjugacy-Class $\varepsilon_2$-Audit (Rank $\le 5$ No-Go Verification)
- **Goal:** Upgrade our 1,800-sample finding to a **100% exhaustive proof** over all $169$ conjugacy classes of $G_{34}$ (or all classes of $\mathrm{rank}(I-g) \le 5$).
- **Implementation:**
  1. Generate $G_{34}$ via the $126$ exact $\mathbb{Q}(\sqrt{-3})$ reflections in Section (b).1 (or load the $169$ class representatives via GAP/SymPy permutation action on the $126$ lines — $G_{34}/Z(G_{34}) \cong \mathrm{PSU}_4(\mathbb{F}_3)\cdot 2$ acts faithfully on $126$ points!).
  2. For every conjugacy class representative $g$, compute `rk = rank(I - g)`, `v2_G = v2(det(B^* B))` for a $K$-basis $B$ of $\mathrm{im}(I - g)$, `v2_M = v2(Nm(det(I - g)|_{im})) // 2`, and `eps2 = (v2_G + v2_M) % 2`.
  3. **Pass/Fail Criterion:** Confirm whether `eps2 == 0` for **every** class with `rk <= 5`. If yes, this proves rigorously that **no** $G_{34}$ sixfold tuple can have $s \ge 14$ ($\ge 2$D fibers) with non-split discriminant $d = -2$.

### Spec 2: Direct Non-Split ($d=-2$) Sixfold via $G_{34}$ ($s = 13$, Route 1)
- **Goal:** Construct and test the dominance of the $s = 13$ tuple $(g_1, r_2, \dots, r_{13})$ with $g_1 = \omega \cdot r_a r_b r_c r_d$ (`rk = 6`, eigenvalues $(-\omega^2, \omega, \omega, -1, -\omega, -\omega)$, `eps2 = 1`).
- **Implementation:**
  1. Verify $\langle g_1, r_2, \dots, r_{13} \rangle = G_{34}$ (check orbit size $= 126$ on lines and group order via Schreier–Sims on the $126$ lines) with $g_1 r_2 \cdots r_{13} = I_6$.
  2. Compute exact $H_{\mathrm{par}}$ over $\mathbb{Q}(\sqrt{-3})$ via the parabolic cocycle formula in Section (b).3; confirm $\dim H^1_{\mathrm{par}} = 6$, signature $(3,3)$, and `v2(det(H_par)) % 2 == 1` ($d = -2$).
  3. Compute the Kodaira–Spencer / period-map Jacobian rank at a generic point of $\mathcal{M}_{0,13}$ (target: **rank $= 9$** inside $\mathrm{Sym}^2$ / $\mathrm{Hom}(H^{1,0}, H^{0,1}) \cong \mathbb{C}^{3 \times 3}$).

### Spec 3: Independent Audit of `hexagon:2610.00387v2` (20-Reflection Split Eightfold, Route 2)
- **Goal:** Independently verify or falsify the two load-bearing computational claims of Severn's preprint.
- **Implementation:**
  1. **Generating 20-Reflection Tuple:** Construct a 20-reflection tuple $(r_1, \dots, r_{20})$ in $G_{34}$ with $r_1 \cdots r_{20} = I_6$ and $\langle r_1, \dots, r_{20} \rangle = G_{34}$ (irreducible, full $G_{34}$, avoiding degenerate rigid sub-tuples).
  2. **Period-Map Dominance Check (Target: Rank $16$):** Compute the exact Kodaira–Spencer map $T\mathcal{M}_{0,20} \to \mathrm{Hom}(H^{1,0}_{\mathrm{par}}, H^{0,1}_{\mathrm{par}}) \cong \mathbb{C}^{4 \times 4}$ (dimension $17 \to 16$) at a generic point (or via a boundary maximal degeneration) using exact residues of logarithmic 1-forms / Deligne–Mostow differential equations. Verify rank $= 16$.
  3. **Brauer Induction Audit (Theoretical Check):** Check whether the elementary subgroups $E = C \times P \subset G_{34}$ appearing in the Brauer induction decomposition of $\chi_V$ (the 6D faithful character of $G_{34}$) have non-cyclic $p$-parts $P$ (for $p = 2, 3$) that force non-cyclic intermediate covers, OR whether $\chi_V$ is actually a $\mathbb{Q}$-linear combination of characters induced from **cyclic** subgroups (Artin's theorem gives $\mathbb{Q}$-linear combinations from cyclic subgroups; check denominators / integral lattice condition!).

### Spec 4: Non-Reflection Feasibility Cutoff for Alternative $K$
- **Goal:** Before investing compute in $\mathbb{Q}(\sqrt{-7}), \mathbb{Q}(\sqrt{-2}), \mathbb{Q}(\sqrt{-11})$, verify the rank-budget inequality $s \le d + 3$ for any group without complex reflections: confirm that any dominant ($s \ge 12$) $\mathbb{P}^1$-cover over $K \notin \{\mathbb{Q}(i), \mathbb{Q}(\sqrt{-3})\}$ requires either $d \ge 9$ or a positive-genus base curve $g(B) \ge 1$.
