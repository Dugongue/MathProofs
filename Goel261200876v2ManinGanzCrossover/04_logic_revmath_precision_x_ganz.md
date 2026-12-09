# Worker 4 Crossover Report: Effective Logic, Reverse Mathematics, Weihrauch Reducibility, Proof Complexity, and Effective Hodge / Arakelov Frontiers vs. Goel (`hexagon:2612.00876v2`)

**Assigned Paper Sections (Read Completely):**
- `Goel_Dynamical_Mordell_Lang_Decidability_v1.32.tex`:
  - Lines 225–503 (Statement of main results, Table 1, notation)
  - Lines 504–591 (Section 2: Effective Diophantine inputs, projective presentations, logarithmic $1$-forms, AG primitives `(P1)–(P4)`)
  - Lines 1397–1694 (Appendices A, B, C: Veronese-conic & Segre logarithmic $1$-forms, integer-lift size normalization & coset extraction, explicit precision & lattice-splitting computations)

**Manin/Ganz/Hodge Corpus Crossed Against:**
- `sec08_effective_hodge_and_logic.tex` (Arithmetical hierarchy, Shoenfield absoluteness, Post–Hodge dichotomy, André $\Delta^0_1$ collapse, 9-node Reverse Math, 15-node Weihrauch lattice, Abelian Intrinsic Coordinate Forcing on $E^M$)
- `sec09_arakelov_shtuka_and_frontiers.tex` (Arakelov/BGS height–degree coupling, Vojta bounded-degree non-stabilization, dynamical $\mathrm{SP}^{n,n}$ Skolem positivity)
- `m3_revmath_weihrauch_hodge_grand_map.py`, `r15_effq_and_real_hodge_revmath.py`
- `02_numerical_hodge.md`, `03_reverse_math.md`
- `BoundedManinProofComplexity/README.md`
- `LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover/README.md`
- `w_l4_sharp_ominimality_effective_cdk_hodge_loci.md`
- `DynamicalMordellLangUnipotentManinCrossover/README.md` (checked to avoid repeating Theorems 1–5)

---

## Executive Summary Table of New Theorems

| Theorem | Core Result | Dependency Status |
| :--- | :--- | :--- |
| **Theorem A** | **(1) Unconditional De-Conditionalization of Goel's Abelian Torsion & Néron–Tate Lattice Engine:** Eliminates Alpöge `(2)` (Lang–Silverman) and `(3)` (Uniform Torsion) from `lem:torsion_oracle`, `thm:relation_lattice`, `thm:cayley_hamilton_orbit`, `lem:semiabelian_sublattice`, and all downstream theorems (`thm:main1`(a), `thm:main2`(b), `thm:main3`(c)(ii), `rem:k2_unipotent`). **(2) Algebraic-vs-Analytic Weihrauch Phase Transition for Abelian Torsion & Mordell–Weil Rank:** $\mathsf{id}$ on algebraic $A/F$ vs. $\mathrm{IsTorsion}_{\le D} \equiv_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{IsTorsion} \equiv_{\mathrm{W}} \mathrm{LPO}' \parallel_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} \equiv_{\mathrm{W}} \mathrm{MinOrder}$ on $E_i(\mathbb{C}_{\mathrm{comp}})$. | **100% UNCONDITIONAL** |
| **Theorem B** | **(1) $\Pi^0_3$ Placement, Shoenfield Absoluteness, and Post-Collapse vs. Post-Failure Dichotomy** separating qualitative $\mathrm{DML}_1 \in \Pi^0_3$ from $\RHC_{\Qbar} \in \Pi^0_2$. **(2) Exact 3-Node Weihrauch Calibration of Semilinear DML Streams ($\mathsf{SLin}$):** $\mathsf{id} <_{\mathrm{W}} \mathsf{DML\text{-}Empty}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathsf{DML\text{-}Fin}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{Lim}_2 <_{\mathrm{W}} \mathsf{DML\text{-}Full}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} <_{\mathrm{W}} \mathrm{Lim}$, with $\mathrm{Lim}_2 <_{\mathrm{W}} \mathrm{LPO}' \equiv_{\mathrm{W}} \mathsf{BddLift}_{\mathrm{FC}}$ and $\mathrm{Lim}_2 \parallel_{\mathrm{W}} \mathrm{LPO}^*$. **(3) Unconditional Post-Collapse Twin for Split-Polynomial Curve Periodicity** (`thm:main3`(a)). | **100% UNCONDITIONAL** |
| **Theorem C** | **Sharp Rank $1 \mid 2$ Algebraic Proof-Complexity Wall & Exact Unboxed Degree Equivalence for Commuting Unipotent Orbit-Hitting:** Rank $1$ (commuting transvections) has degree-$1$ NS/PC refutations over every field; Rank $2$ (commuting unipotent bireflections, joint nilpotency index $3$) yields an **unboxed** orbit-hitting ideal $\mathcal{U}^{\mathrm{unbox}}_\varphi$ satisfying $\frac{1}{2}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi) \le \deg_{\mathrm{NS/PC}}(\mathcal{U}^{\mathrm{unbox}}_\varphi) \le \max(3, \deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi))$ over **every** field $\mathbb{F}$, giving $\Omega(n)$ unboxed PC degree, $\exp(\Omega(n))$ PC size, Tseitin characteristic separation, and native-variable $\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ collapse. | **100% UNCONDITIONAL** (citing standard 3-CNF PC/Frege lower bounds & `arXiv:2612.13640`) |
| **Theorem D** | **(1) Effective Rational & $S$-Integral Hodge-Ring Enumeration on Curves in Moduli Spaces** (making `sec09` `thm:vojta-non-stabilization`(1) at $r=1$ effective via Alpöge `(6)` + André $\Delta^0_1$ collapse). **(2) Unified Four-Layer Complexity Stratification on Fixed $E^M/\Q$** integrating Static Hodge, Unconditional Mordell–Weil Lattice (Thm A), Skolem-hard $k=1$ DML, and $\Sigma^0_1$-complete Intrinsic Coordinate Forcing / $k=9$ Unipotent DML. | Part (1): **CONDITIONAL ON ALPÖGE (2026) / GOEL `thm:alpoge_inputs`(6)**; Part (2): **UNCONDITIONAL** except $k=1$ DML upper bound (**CONDITIONAL ON ALPÖGE `(1a)+(4)` ONLY**, `(2)–(3)` removed by Thm A) |

---

## Theorem A: Unconditional De-Conditionalization of Goel's Abelian Torsion & Néron–Tate Lattice Engine, and the Algebraic-vs-Analytic Weihrauch Phase Transition

**Dependency Status:** **100% UNCONDITIONAL** (zero inputs from Alpöge `thm:alpoge_inputs`).

### Statement

**Part (1) (Unconditional Elimination of Alpöge `(2)` and `(3)` from Goel's Abelian Lattice Pipeline).**
Let $(A, c, \rho, \mathrm{law}, 0_A)$ be an effectively presented projective abelian variety of dimension $g \ge 1$ over a number field $K$ (Goel `def:abelian_presentation`, lines 508–515), and let $F/K$ be an explicitly presented finite extension.
1. *(Unconditional exact torsion subgroup and primitive-recursive bound.)* Using only Goel's unconditional symmetric Segre height theorem (`thm:segre_sym`, Appendix C, lines 1461–1485) and effective projective Northcott enumeration (Primitive `(P4)`, line 589), an explicit **unconditional** (and primitive-recursive) algorithm computes the exact finite torsion subgroup $A(F)_{\tors}$, its exact cardinality $|A(F)_{\tors}|$, and for every $Q \in A(F)$ decides $Q \in A(F)_{\tors}$ and outputs $\mathrm{ord}(Q)$.
2. *(Unconditional strict canonical height gap.)* An explicit **unconditional** algorithm computes a strictly positive rational lower bound $\mu_{\mathrm{uncond}}(A, F) > 0$ such that
   $$\hat{h}_{c_{\mathrm{sym}}}(Q) \;\ge\; \mu_{\mathrm{uncond}}(A, F) \qquad \text{for every } Q \in A(F) \setminus A(F)_{\tors}.$$
3. *(De-conditionalization of Goel's lattice and dynamical theorems.)* Consequently, Goel's `lem:torsion_oracle` (line 619), `thm:relation_lattice` (line 631, proved in Appendix C, lines 1487–1494), `thm:cayley_hamilton_orbit` (line 637), and `lem:semiabelian_sublattice` (line 907) are **100% unconditional**. In particular, Theorem `thm:alpoge_inputs`(2) (Lang–Silverman) and Theorem `thm:alpoge_inputs`(3) (Uniform Torsion) are **completely eliminated** from all of Goel's main results:
   - `thm:main1`(a) (Abelian DML) depends only on Alpöge `(1a)` and `(4)`;
   - `thm:main2`(b)(i)–(ii) (Semiabelian & commuting augmented-diagonalizable DML) depend only on `(1a)–(1b)`, `(4)` (for $k=1$), and `(5)`;
   - `thm:main3`(c)(ii) (Two-orbit intersections on abelian varieties) depends only on `(4)` and `(5)`;
   - `rem:k2_unipotent` ($k=2$ commuting unipotent DML on $E^d$) depends only on `(6)` (Effective Siegel).

**Part (2) (Algebraic-vs-Analytic Mordell–Weil Lattice Phase Transition in the Weihrauch Lattice).**
Directly paralleling the Picard-rank phase transition $\rho(E_i \times E_\tau)$ of `sec08_effective_hodge_and_logic.tex` Theorem `thm:weihrauch_15node`(2) and the bound-finding incomparability of Theorem `thm:weihrauch_15node`(4):
1. *(Algebraic number-field inputs.)* Given effectively presented $(A/F, g_1, \dots, g_s)$, the problems $\mathrm{IsTorsion}$, $\mathrm{MinOrder}$, $\mathrm{MWRank}$ (computing $r_\Gamma$), and $\mathrm{RelationLattice}$ (computing $\Lambda_\Gamma$) all have Weihrauch degree **$\mathsf{id}$** ($\Delta^0_1$, unconditionally by Part (1)).
2. *(Analytic computable-complex-torus inputs.)* Even on the **fixed** elliptic curve $E_i = \mathbb{C}/(\Z + i\Z)$ with computable points $P = [z] \in E_i(\mathbb{C}_{\mathrm{comp}})$ (given by fast-Cauchy names of $z \in \mathbb{C}$):
   - Bounded-order torsion decision $\mathrm{IsTorsion}_{\le D}(P) \equiv (\exists m \in \{1,\dots,D\},\ mP = 0)$ has exact Weihrauch degree **$\mathrm{LPO}$** (parallel: **$\mathrm{Lim}$**);
   - Unbounded torsion decision $\mathrm{IsTorsion}(P) \equiv (P \in E_i(\mathbb{C}_{\mathrm{comp}})_{\tors})$, equivalently deciding $\rk(\langle P \rangle) = 0$ vs. $1$, has exact Weihrauch degree **$\mathrm{LPO}'$** (parallel: **$\mathrm{Lim}'$**, Reverse Math **$\mathrm{ACA}_0$**);
   - On promised-torsion points $P \in E_i(\mathbb{C}_{\mathrm{comp}})_{\tors}$, both finding any annihilating multiple ($\mathrm{FindMultiple}$) and computing the exact minimal order ($\mathrm{MinOrder}$) have exact Weihrauch degree **$\mathsf{C}_{\mathbb{N}}$**;
   - Consequently, **exact torsion-order computation and torsion decision are strictly Weihrauch-incomparable**:
     $$\mathrm{MinOrder} \;\equiv_{\mathrm{W}}\; \mathrm{FindMultiple} \;\equiv_{\mathrm{W}}\; \mathsf{C}_{\mathbb{N}} \;\parallel_{\mathrm{W}}\; \mathrm{LPO}' \;\equiv_{\mathrm{W}}\; \mathrm{IsTorsion}.$$

### Proof

**Proof of Part (1).**
1. Inspect the proof of `thm:segre_sym` in Goel Appendix C (lines 1461–1485): it uses only Primitive `(P3)` (radical ideals, Gröbner bases), the complete subtraction laws `law`, Serre vanishing $H^1(\PP^N, \mathcal{I}_A(4m)) = 0$ for $m \gg 0$, and placewise triangle/ultrametric height bounds. It invokes **zero** parts of `thm:alpoge_inputs`. Thus it unconditionally computes the symmetric embedding $c_{\mathrm{sym}} : A \hookrightarrow \PP^N_K$, its radical ideal $I_{\mathrm{sym}}(A)$, and an explicit rational constant $C_{\mathrm{diff}} \ge 0$ such that
   $$\left|\hat{h}_{c_{\mathrm{sym}}}(P) - \frac{h_{c_{\mathrm{sym}}}(2^k P)}{4^k}\right| \;\le\; \frac{C_{\mathrm{diff}}}{4^k} \qquad \text{for all } P \in A(\Qbar) \text{ and all } k \ge 0.$$
   Setting $k = 0$ gives $|\hat{h}_{c_{\mathrm{sym}}}(P) - h_{c_{\mathrm{sym}}}(P)| \le C_{\mathrm{diff}}$ for all $P \in A(\Qbar)$ (absolute Weil height, hence valid over every finite extension $F/K$ with the same $C_{\mathrm{diff}}$).
2. By Primitive `(P4)` (line 589), enumerate the finite Northcott box $S_{\PP^N} := \{[z] \in \PP^N(F) : h(z) \le 1 + C_{\mathrm{diff}}\}$, and filter by exact evaluation of the generators of $I_{\mathrm{sym}}(A)$ to obtain the exact finite set
   $$S \;:=\; \bigl\{P \in A(F) : h_{c_{\mathrm{sym}}}(P) \le 1 + C_{\mathrm{diff}}\bigr\}.$$
   Since $L_{\mathrm{sym}}$ is an ample symmetric line bundle on $A$, $\hat{h}_{c_{\mathrm{sym}}}(P) = 0 \iff P \in A(F)_{\tors}$. For every $P \in A(F)_{\tors}$, we have $h_{c_{\mathrm{sym}}}(P) \le \hat{h}_{c_{\mathrm{sym}}}(P) + C_{\mathrm{diff}} = C_{\mathrm{diff}} \le 1 + C_{\mathrm{diff}}$, hence $A(F)_{\tors} \subseteq S$. Therefore $|A(F)_{\tors}| \le |S|$, and for any $P \in S$,
   $$P \in A(F)_{\tors} \;\Longleftrightarrow\; \exists m \in \{1, \dots, |S|\},\ mP = 0_A,$$
   which is decided exact-algebraically using `law`. This computes the exact finite group $A(F)_{\tors}$. For arbitrary $Q \in A(F)$, testing $Q \in A(F)_{\tors}$ is simply checking membership in the finite list $A(F)_{\tors}$ (which is primitive recursive, since Castelnuovo–Mumford regularity of $I_{\mathrm{sym}}(A)$, Kollár/Krick–Pardo–Sombra effective Nullstellensatz bounds for $(e, A_{i,k})$, and Northcott enumeration are all primitive recursive).
3. Now enumerate the finite non-torsion set $S_{\mathrm{nt}} := S \setminus A(F)_{\tors}$. For each $P \in S_{\mathrm{nt}}$, we have $\hat{h}_{c_{\mathrm{sym}}}(P) > 0$, hence $h_{c_{\mathrm{sym}}}(2^k P) \ge 4^k \hat{h}_{c_{\mathrm{sym}}}(P) - C_{\mathrm{diff}} \to +\infty$ as $k \to \infty$. For each $k = 0, 1, 2, \dots$, compute a rational approximation $\tilde{h}_k(P)$ to $h_{c_{\mathrm{sym}}}(2^k P)$ with $|\tilde{h}_k(P) - h_{c_{\mathrm{sym}}}(2^k P)| \le 1$ (computable from the finite and archimedean places of $F$). Search $k = 0, 1, 2, \dots$ until $\tilde{h}_k(P) > 2 C_{\mathrm{diff}} + 2$; this must terminate at some finite $k(P) \in \N$, at which point $h_{c_{\mathrm{sym}}}(2^{k(P)} P) > 2 C_{\mathrm{diff}} + 1$, so
   $$\hat{h}_{c_{\mathrm{sym}}}(P) \;\ge\; \frac{h_{c_{\mathrm{sym}}}(2^{k(P)} P) - C_{\mathrm{diff}}}{4^{k(P)}} \;>\; \frac{C_{\mathrm{diff}} + 1}{4^{k(P)}} \;=:\; \eta(P) \;>\; 0.$$
   Set $\mu_{\mathrm{uncond}}(A, F) := \min\bigl(\{1\} \cup \{\eta(P) : P \in S_{\mathrm{nt}}\}\bigr) > 0$. For any non-torsion $Q \in A(F) \setminus A(F)_{\tors}$: either $\hat{h}_{c_{\mathrm{sym}}}(Q) > 1 \ge \mu_{\mathrm{uncond}}(A, F)$, or $\hat{h}_{c_{\mathrm{sym}}}(Q) \le 1$, in which case $h_{c_{\mathrm{sym}}}(Q) \le 1 + C_{\mathrm{diff}}$ so $Q \in S_{\mathrm{nt}}$ and $\hat{h}_{c_{\mathrm{sym}}}(Q) \ge \eta(Q) \ge \mu_{\mathrm{uncond}}(A, F)$.
4. Replacing $\mu(F, g)$ by $\mu_{\mathrm{uncond}}(A, F)$ and $T_{\max}(F, g)$ by $|A(F)_{\tors}|$ in Goel's proofs of `lem:torsion_oracle`, `thm:relation_lattice` (Appendix C, lines 1487–1494), `thm:cayley_hamilton_orbit`, and `lem:semiabelian_sublattice` removes every invocation of `thm:alpoge_inputs`(2)–(3) in the entire paper (verified by exhaustive grep of `Goel_Dynamical_Mordell_Lang_Decidability_v1.32.tex`). Note the conceptual distinction: Alpöge `(2)–(3)` give bounds *uniform* in $A$, whereas our $\mu_{\mathrm{uncond}}(A, F)$ and $|A(F)_{\tors}|$ depend on the presentation of $A$—which is all any algorithm taking $A$ as input ever needs!

**Proof of Part (2).**
- **Algebraic case:** Immediate from Part (1).
- **$\mathrm{IsTorsion}_{\le D} \equiv_{\mathrm{W}} \mathrm{LPO}$:** For $P = [z] \in E_i(\mathbb{C}_{\mathrm{comp}})$, $\exists m \in \{1,\dots,D\},\ mz \in \Z + i\Z$ is a finite disjunction of $\Pi^0_1$ zero-tests $\mathrm{dist}(mz, \Z + i\Z) = 0$, hence $\Pi^0_1$ ($\le_{\mathrm{W}} \mathrm{LPO}$). Conversely, given $p \in 2^\N$, $x(p) := \sum_{k=1}^\infty p(k) 2^{-k-2} \in [0, 1/2)$ satisfies $x(p) = 0 \iff p = 0^\omega$, and for $D = 1$, $[x(p)] = 0 \iff p = 0^\omega$, giving $\mathrm{LPO} \le_{\mathrm{W}} \mathrm{IsTorsion}_{\le 1}$.
- **$\mathrm{IsTorsion} \equiv_{\mathrm{W}} \mathrm{LPO}'$:**
  - *Upper bound:* $P = [x + iy]$ is torsion $\iff \exists m \in \Z_{>0},\ \forall k \in \N,\ \mathrm{dist}(m(x + iy), \Z + i\Z) \le 2^{-k}$, which is $\Sigma^0_2$ in the Cauchy name of $(x, y)$, hence $\le_{\mathrm{W}} \mathrm{LPO}'$.
  - *Lower bound:* Represent an instance of $\mathrm{LPO}'$ as $q \in \N^\N$ asking whether $q$ is eventually zero ($\exists m \forall k \ge m, q(k) = 0$). Define the uniformly fast-Cauchy computable real
    $$x(q) \;:=\; \sum_{k=1}^{\infty} \mathbf{1}_{q(k) \neq 0} \cdot 2^{-k!} \;\in\; [0, 1]$$
    (tail bound $\sum_{k > N} 2^{-k!} < 2^{-(N+1)! + 1} < 2^{-N}$) and set $P(q) := [x(q)] \in E_i(\mathbb{C}_{\mathrm{comp}})$.
    - If $q$ is eventually zero, $x(q)$ is a finite dyadic sum, hence $x(q) \in \Q$ and $P(q) \in E_i(\mathbb{C}_{\mathrm{comp}})_{\tors}$.
    - If $q$ is infinitely often nonzero, then for infinitely many $k$ the truncation $p_k / 2^{k!} = \sum_{j \le k} \mathbf{1}_{q(j)\neq 0} 2^{-j!}$ satisfies $0 < |x(q) - p_k / 2^{k!}| < 2 \cdot 2^{-(k+1)!} = 2 \cdot (2^{k!})^{-(k+1)}$, so $x(q)$ is a Liouville number (hence transcendental, in particular irrational), and $P(q)$ is non-torsion.
    Thus $\mathrm{LPO}' \le_{\mathrm{W}} \mathrm{IsTorsion}$.
- **$\mathrm{FindMultiple} \equiv_{\mathrm{W}} \mathrm{MinOrder} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:**
  - *Upper bound ($\mathrm{MinOrder} \le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$):* For a promised-torsion $P = [z]$, define $B \subseteq \N^2$ by
    $$(m, k) \in B \;\Longleftrightarrow\; m \ge 1 \;\wedge\; mz \in \Z + i\Z \;\wedge\; \forall d \in \{1, \dots, m-1\},\ \mathrm{dist}(dz, \Z + i\Z) \ge 2^{-k}.$$
    Each conjunct is $\Pi^0_1$ in the Cauchy name of $z$, so $B$ is a $\Pi^0_1$ subset of $\N^2 \cong \N$. Since $P$ is torsion, $(\mathrm{ord}(P), k_0) \in B$ for sufficiently large $k_0$, so $B \neq \emptyset$. Every $(m, k) \in B$ satisfies $m = \mathrm{ord}(P)$, so projecting $(m, k) \mapsto m$ gives $\mathrm{MinOrder} \le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$ (and trivially $\mathrm{FindMultiple} \le_{\mathrm{W}} \mathrm{MinOrder}$).
  - *Lower bound ($\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathrm{FindMultiple}$):* Given $f : \N \to \N$ enumerating $\N \setminus A$ ($A \neq \emptyset$), set $n_s := \min(\N \setminus \{f(0), \dots, f(s)\})$ for $s \ge 0$ ($n_{-1} := -1$). Then $n_s$ is non-decreasing and stabilizes to $n^* = \min A$ at $s^* := \min\{s \ge 0 : n_s = n^*\}$. Define the uniformly fast-Cauchy computable real
    $$x(f) \;:=\; \sum_{\substack{s \ge 1 \\ n_s > n_{s-1}}} 2^{-s} \;\in\; [0, 1].$$
    If $s^* = 0$, then $x(f) = 0$ and any $m \ge 1$ gives $n_m = n_0 = n^*$. If $s^* \ge 1$, then $x(f) = a / 2^{s^*}$ with $a$ odd, so $P(f) := [x(f)]$ is torsion, and any $m \ge 1$ with $m P(f) = 0$ satisfies $2^{s^*} \mid m$, hence $m \ge 2^{s^*} \ge s^*$, giving $n_m = n_{s^*} = \min A \in A$.
- **Incomparability:** $\mathsf{C}_{\mathbb{N}} \parallel_{\mathrm{W}} \mathrm{LPO}'$ is proved in `sec08_effective_hodge_and_logic.tex` Theorem `thm:weihrauch_15node`(4) (line 263: $\mathbf{\Delta}^0_2$-measurability vs. 2-output barrier). $\square$

---

## Theorem B: Arithmetical Hierarchy, Post-Collapse vs. Post-Failure Dichotomy, and Exact Weihrauch Calibration of Qualitative-to-Effective DML

**Dependency Status:** **100% UNCONDITIONAL** (with conditional collapse notes explicitly marked).

### Statement

**Part (1) (Exact $\Pi^0_3$ Placement, Shoenfield Absoluteness, and Post-Failure vs. $\RHC_{\Qbar} \in \Pi^0_2$).**
Let $\mathcal{C}$ be any $\Delta^0_1$-coded class of algebraic dynamical systems $(X/K, f, P, V)$ over number fields. The qualitative Dynamical Mordell–Lang Conjecture
$$\mathrm{DML}_1(\mathcal{C}) \;\equiv\; \forall (X, f, P, V) \in \mathcal{C},\ \exists (F, (a_i, d_i)_{i=1}^L),\ \forall n \in \N,\ \Bigl(f^n(P) \in V(K) \iff n \in F \cup \bigcup_{i=1}^L (a_i + d_i \N)\Bigr)$$
satisfies:
1. $\mathrm{DML}_1(\mathcal{C}) \in \mathbf{\Pi^0_3} \subset \Pi^1_2$; hence by Shoenfield's Absoluteness Theorem, $\mathrm{DML}_1(\mathcal{C})$ can **never** be proved independent of $\mathrm{ZFC}$ by set-theoretic forcing or passage to $L$, and (extending `sec08` `prop:pi01_vs_pi02_correction`) $\mathrm{ZFC}$-independence does not imply truth in $\N$.
2. *(Post-Collapse vs. Post-Failure Dichotomy.)* Whereas $\RHC_{\Qbar} \in \Pi^0_2$ ($\Pi^0_1 \to \Sigma^0_1$) forces truth $\implies$ decidability ($\Delta^0_1$) by Post's Theorem (`sec08` `thm:post_hodge_dichotomy`), qualitative $\mathrm{DML}_1(\mathcal{C}) \in \Pi^0_3$ suffers **Post Failure**: truth of qualitative $\mathrm{DML}_1(\mathcal{C})$ does **not** imply decidability of emptiness $\mathrm{DML}_{\neq\emptyset}(\mathcal{C})$ (witnessed arithmetically by $k=1$ abelian DML, which is unconditionally qualitatively true by Ghioca–Tucker 2009 yet many-one above the integer Skolem problem by Goel `prop:skolem_hardness`, and uniformly by Part (2)).

**Part (2) (Exact 3-Node Weihrauch Calibration of Semilinear DML Streams).**
Let $\mathsf{SLin} \subseteq \{0, 1\}^\N$ be the set of characteristic functions $\chi_S$ of semilinear subsets $S \subseteq \N$ (finite unions of singletons and arithmetic progressions). Consider the three canonical problems on $\chi_S \in \mathsf{SLin}$:
- $\mathsf{DML\text{-}Empty}_{\mathrm{str}}(\chi_S)$: decide whether $S = \emptyset$;
- $\mathsf{DML\text{-}Fin}_{\mathrm{str}}(\chi_S)$: decide whether $S$ is finite;
- $\mathsf{DML\text{-}Full}_{\mathrm{str}}(\chi_S)$: output an exact finite semilinear presentation $(F, (a_i, d_i)_{i=1}^L)$ of $S$.

Then in the Weihrauch lattice $(\mathcal{W}, \le_{\mathrm{W}})$, the following exact equivalences, strict separations, and incomparabilities hold unconditionally:
$$\mathsf{id} \;<\!_{\mathrm{W}}\; \mathsf{DML\text{-}Empty}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{LPO} \;<\!_{\mathrm{W}}\; \mathsf{DML\text{-}Fin}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{Lim}_2 \;<\!_{\mathrm{W}}\; \mathsf{DML\text{-}Full}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}} \;<\!_{\mathrm{W}}\; \mathrm{Lim},$$
and in sharp contrast to Hodge mod-$p$ Finite/Cofinite bounded lifting (`sec08` Theorem `thm:weihrauch_15node`(4), $\mathsf{BddLift}_{\mathrm{FC}} \equiv_{\mathrm{W}} \mathrm{LPO}'$):
$$\mathsf{DML\text{-}Fin}_{\mathrm{str}} \;\equiv_{\mathrm{W}}\; \mathrm{Lim}_2 \;<\!_{\mathrm{W}}\; \mathrm{LPO}' \;\equiv_{\mathrm{W}}\; \mathsf{BddLift}_{\mathrm{FC}}, \qquad \mathsf{DML\text{-}Fin}_{\mathrm{str}} \;\parallel_{\mathrm{W}}\; \mathrm{LPO}^*.$$

**Part (3) (Unconditional Post-Collapse Twin for Split-Polynomial Curve Periodicity).**
In contrast to general $\Pi^0_3$ DML, Goel's unconditional fixed-field pullback-or-periodic dichotomy (`thm:main3`(a) / `thm:pullback_dichotomy`, line 465) establishes an exact $\Sigma^0_1 = \Pi^0_1$ coincidence for $F$-periodicity of geometrically irreducible curves $E \subset \A^2_{K'}$ under equal-degree split polynomials $F = (f_1, f_2)$ (at least one non-monomial), directly paralleling André's unconditional $\Hdg^{2p}(A) = \mathrm{Mot}^{2p}(A) \in \Pi^0_1 \cap \Sigma^0_1$ (`sec08` `thm:andre_delta01_collapse`(1)). Hence curve periodicity collapses unconditionally to $\Delta^0_1$ ($\mathsf{id}$), and the non-periodic pullback-termination direction is a $\Pi^0_2$ sentence.

### Proof

**Proof of Part (1).**
For any explicit $(X/K, f, P, V)$, evaluating $f^n(P)$ and testing $f^n(P) \in V(K)$ is computable in $n$, and testing $n \in F \cup \bigcup_{i=1}^L (a_i + d_i \N)$ is computable in $(n, F, (a_i, d_i))$. Thus $\mathrm{DML}_1(\mathcal{C})$ has prefix $\forall \exists \forall (\Delta^0_1)$, i.e., $\Pi^0_3 \subset \Pi^1_2$. Shoenfield absoluteness follows identically to `sec08` `thm:hierarchy_shoenfield`(4).

**Proof of Part (2).**
1. **$\mathsf{DML\text{-}Empty}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{LPO}$:** $S = \emptyset \iff \forall n,\ \chi_S(n) = 0$ is $\Pi^0_1$ ($\le_{\mathrm{W}} \mathrm{LPO}$). Conversely, given $p \in 2^\N$, defining $\chi_S(n) = 1$ iff $n = \min\{k : p(k) = 1\}$ (i.e., $p(n) = 1$ and $\forall k < n, p(k) = 0$) produces $|S| \le 1$, so $\chi_S \in \mathsf{SLin}$ and $S = \emptyset \iff p = 0^\omega$, giving $\mathrm{LPO} \le_{\mathrm{W}} \mathsf{DML\text{-}Empty}_{\mathrm{str}}$.
2. **$\mathsf{DML\text{-}Fin}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathrm{Lim}_2$:**
   - *$\mathrm{Lim}_2 \le_{\mathrm{W}} \mathsf{DML\text{-}Fin}_{\mathrm{str}}$:* Every convergent sequence $x \in \{0, 1\}^\N$ is either eventually $0$ (finite, $\in \mathsf{SLin}$) or eventually $1$ (cofinite, $\in \mathsf{SLin}$, infinite), with $\lim x = 0 \iff x$ is finite.
   - *$\mathsf{DML\text{-}Fin}_{\mathrm{str}} \le_{\mathrm{W}} \mathrm{Lim}_2$:* Given $\chi_S \in \mathsf{SLin}$, define $y_t := \max\{\chi_S(n) : \lfloor t/2 \rfloor \le n \le t\} \in \{0, 1\}$ for $t \in \N$.
     - If $S$ is finite, choose $N_0$ with $\chi_S(n) = 0$ for all $n > N_0$; then for all $t \ge 2 N_0 + 2$, $\lfloor t/2 \rfloor > N_0$, so $y_t = 0$, hence $\lim_{t \to \infty} y_t = 0$.
     - If $S$ is infinite, since $S \in \mathsf{SLin}$, $S$ contains an arithmetic progression $a + d\N$ ($a \in \N, d \ge 1$). For all $t \ge 2 \max(a, d) + 2$, the interval $[\lfloor t/2 \rfloor, t]$ starts at $L = \lfloor t/2 \rfloor \ge a$ and has length $t - L = \lceil t/2 \rceil \ge d$, so setting $m := \lceil (L - a)/d \rceil \ge 0$ gives $a + m d \in [L, t] \cap S$, hence $y_t = 1$. Thus $\lim_{t \to \infty} y_t = 1$.
3. **$\mathsf{DML\text{-}Full}_{\mathrm{str}} \equiv_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:**
   - *$\mathsf{DML\text{-}Full}_{\mathrm{str}} \le_{\mathrm{W}} \mathsf{C}_{\mathbb{N}}$:* Code finite tuples $w = (F, (a_i, d_i)_{i=1}^L)$ into $\N$. For $\chi_S \in \mathsf{SLin}$, the set $\{w \in \N : \forall n \in \N\, (\chi_S(n) = 1 \iff n \in \mathrm{Sem}(w))\}$ is a nonempty $\Pi^0_1$ subset of $\N$.
   - *$\mathsf{C}_{\mathbb{N}} \le_{\mathrm{W}} \mathsf{DML\text{-}Full}_{\mathrm{str}}$:* Given $f : \N \to \N$ enumerating $\N \setminus A$ ($A \neq \emptyset$), define $n_s := \min(\N \setminus \{f(0), \dots, f(s)\})$ stabilizing to $n^* = \min A$ at stage $s^*$. Define $\chi_S(0) = 0$ and $\chi_S(s) = 1 \iff n_s > n_{s-1}$ for $s \ge 1$. Then $S \subseteq \{1, \dots, s^*\}$ is finite (hence $\chi_S \in \mathsf{SLin}$) with $\max(S \cup \{0\}) = s^*$. Any valid semilinear description $(F, \emptyset)$ of $S$ recovers $s^* = \max(F \cup \{0\})$ and outputs $n_{s^*} = \min A \in A$.
4. **Strictness and incomparabilities:**
   - *$\mathrm{Lim}_2 \not\le_{\mathrm{W}} \mathrm{LPO}$:* Suppose $\mathrm{Lim}_2 \le_{\mathrm{W}} \mathrm{LPO}$ via computable $H, K$. On $0^\omega$, if $\mathrm{LPO}(H(0^\omega)) = 1$, then some finite prefix $0^N$ forces $\mathrm{LPO}(H(x)) = 1$ and $K(x, 1) = 0$ for all $x \in [0^N]$, contradicting $x = 0^N 1^\omega$. If $\mathrm{LPO}(H(0^\omega)) = 0$, then some prefix $0^N$ forces $K(x, 0) = 0$ for all $x \in [0^N]$; hence on $x_1 = 0^N 1^\omega$ we must have $\mathrm{LPO}(H(x_1)) = 1$ and $K(x_1, 1) = 1$, forced by some prefix $0^N 1^M$, contradicting $x_2 = 0^N 1^M 0^\omega$.
   - *$\mathsf{C}_{\mathbb{N}} \not\le_{\mathrm{W}} \mathrm{Lim}_2$:* Immediate from the 2-output barrier (`sec08` line 263).
   - *$\mathrm{LPO}' \not\le_{\mathrm{W}} \mathsf{DML\text{-}Fin}_{\mathrm{str}}$ (direct alternating-adversary proof on $\mathsf{SLin}$, independent of $\mathbf{\Delta}^0_2$-measurability):* Suppose $\mathrm{LPO}' \le_{\mathrm{W}} \mathsf{DML\text{-}Fin}_{\mathrm{str}}$ via computable $H, K$, where $\mathrm{LPO}'(q) = 1 \iff q \in 2^\N$ has finitely many $1$s. Fix a prefix $u'$ where $K(u', 0)$ and $K(u', 1)$ both halt; they must output distinct bits (otherwise $K$ is constant on $[u']$, contradicting $u' 0^\omega$ vs. $u' 1^\omega$). In Case A ($K(q, b) = b$ on $[u']$, so $H(q)$ is finite $\iff q$ has finitely many $1$s), construct $u' = w_0 \prec v_1 \prec w_1 \prec \dots$ inductively: at stage $m$, since $w_{m-1} 1^\omega$ has infinitely many $1$s, $H(w_{m-1} 1^\omega)$ is infinite, so some $v_m = w_{m-1} 1^{r_m}$ forces $H$ to emit a new $1$; since $v_m 0^\omega$ has finitely many $1$s, $H(v_m 0^\omega)$ is finite, so some $w_m = v_m 0^{k_m}$ forces $H$ to emit at least $m$ consecutive $0$s. Then $q^* = \lim_m w_m \in [u']$ yields $H(q^*)$ with infinitely many $1$s and arbitrarily long runs of $0$s, so $H(q^*) \notin \mathsf{SLin}$, contradiction. Case B ($K(q, b) = 1 - b$ on $[u']$) is identical with $0$ and $1$ swapped.
   - *$\mathrm{Lim}_2 \parallel_{\mathrm{W}} \mathrm{LPO}^*$:* $\mathrm{LPO}^* \not\le_{\mathrm{W}} \mathrm{Lim}_2$ by the 2-output barrier ($\mathrm{LPO}^*$ on $k$-tuples has $2^k > 2$ outputs), while $\mathrm{Lim}_2 \not\le_{\mathrm{W}} \mathrm{LPO}^*$ because $\mathrm{LPO}^*$ on a $k$-tuple has at most $k$ mind-changes whereas $\mathrm{Lim}_2$ has unbounded mind-changes.

**Proof of Part (3).**
The predicate "$E$ is $F$-periodic" ($\exists r \ge 1,\ F^r(E) = E$) is $\Sigma^0_1$ via `(P1)` and `(P3)`. By Goel's unconditional `thm:main3`(a), it is equivalent to "$\forall m \ge 0$, $F^{-m}(E)$ contains a $K'$-defined geometrically irreducible curve of geometric genus $0$ with at most two points at infinity", which is $\Pi^0_1$ (for each $m$, primary decomposition `(P3)` and effective normalization/genus computation are $\Delta^0_1$). Post's Theorem collapses periodicity to $\Delta^0_1$. $\square$

---

## Theorem C: Sharp Rank $1 \mid 2$ Algebraic Proof-Complexity Wall and Exact Unboxed Degree Equivalence for Commuting Unipotent Orbit-Hitting

**Dependency Status:** **100% UNCONDITIONAL** for the rank $1 \mid 2$ separation and two-sided NS/PC degree equivalence (citing Alekhnovich–Razborov, Ben-Sasson–Impagliazzo, Buss–Grigoriev–Impagliazzo–Pitassi, Ben-Sasson, Impagliazzo–Pudlák–Sgall, and `arXiv:2612.13640` for the transferred 3-CNF lower bounds and $\mathrm{DRAT}^-$ equivalence).

### Statement

Consider the **unboxed commuting unipotent orbit-hitting problem**: given $k$ commuting unipotent matrices $U_1, \dots, U_k \in \mathrm{UT}_M(\Z)$, an initial vector $x_0 \in \Z^M$, and an affine linear target $Z = \{A v = b\} \subset \A^M$, refute the polynomial system $\mathcal{U}(U, x_0, Z) \subset \mathbb{F}[n_1, \dots, n_k]$ expressing $U_1^{n_1} \cdots U_k^{n_k} x_0 \in Z$ over a field $\mathbb{F}$ (with **no** box constraints on $\mathbf{n}$).

1. *(Rank $1$ — Commuting Transvections, Joint Nilpotency Index $2$.)* If $\rk(U_i - I) = 1$ and $(U_i - I)^2 = 0$ for all $i$, then $(U_i - I)(U_j - I) = 0$ for all $i, j$ (`DynamicalMordellLangUnipotentManinCrossover` Thm 2(1)), so $\mathcal{U}(U, x_0, Z)$ is a linear system. Whenever unsatisfiable over $\mathbb{F}$, it admits a **degree-$1$** Nullstellensatz (NS) and Polynomial Calculus (PC) refutation (polynomial size).
2. *(Rank $2$ — Commuting Unipotent Bireflections, Joint Nilpotency Index $3$, Exact Unboxed Equivalence.)* For every 3-CNF formula $\varphi = \bigwedge_{r=1}^m (\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3})$ on $n$ variables, there exist $2s = 2(n + 2m)$ explicit commuting rank-$2$ unipotent bireflections $U_\ell, V_\ell \in \mathrm{UT}_{4s}(\Z)$ (each with $\rk(g - I) = 2$, $(g - I)^2 = 0$, joint nilpotency index $3$), fixed $x_0 \in \Z^{4s}$, and an explicit affine linear target $Z^{\mathrm{unbox}}_\varphi \subset \A^{4s}$ such that the **unboxed** orbit-hitting ideal $\mathcal{U}^{\mathrm{unbox}}_\varphi \subset \mathbb{F}[\mathbf{a}, \mathbf{b}]$ satisfies:
   - *(Exact field-universal unsolvability):* Over **every** field $\mathbb{F}$ (of any characteristic!), $\mathcal{U}^{\mathrm{unbox}}_\varphi$ has a root in $\overline{\mathbb{F}}^{2s}$ if and only if $\varphi$ is satisfiable;
   - *(Exact two-sided NS/PC degree equivalence):* Whenever $\varphi$ is unsatisfiable, over **every** field $\mathbb{F}$,
     $$\frac{1}{2}\,\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi) \;\le\; \deg_{\mathrm{NS/PC}}\bigl(\mathcal{U}^{\mathrm{unbox}}_\varphi\bigr) \;\le\; \max\bigl(3,\; \deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi)\bigr),$$
     where $\mathcal{P}_\varphi = \{x_i^2 - x_i : 1 \le i \le n\} \cup \{(1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3}) : 1 \le r \le m\}$ is the standard polynomial encoding of $\varphi$.
3. *(Unboxed Lower Bounds, Contrast with Manin $B$-Systems, and Native-Variable $\mathrm{DRAT}^-$ Collapse.)*
   - Explicit unsatisfiable commuting unipotent bireflection orbit-hitting families with $O(n)$ generators require **unboxed** PC degree $\Omega(n)$ and PC size $\exp(\Omega(n))$ over every field $\mathbb{F}$, and exhibit sharp characteristic dependence via Tseitin formulas (degree $O(1)$ over $\mathbb{F}_2$, $\Omega(n)$ over $\mathrm{char}(\mathbb{F}) \neq 2$).
   - Unlike general Manin $B$-systems (`BoundedManinProofComplexity` Thm 3.2, where the unboxed NS degree upper bound remains open due to the infinite automorphism group $\mathrm{Aut}(B)(\Q)$), commuting unipotent bireflection orbit-hitting eliminates the symmetry group and achieves a **tight unboxed upper bound** $\le \max(3, \deg(\mathcal{P}_\varphi))$.
   - Restricted to the Boolean box $\{0, 1\}^{2s}$, the native-variable CNF encoding of $\mathcal{U}^{\mathrm{unbox}}_\varphi$ has width $\le 3$, inheriting $\exp(n^{\varepsilon_d})$ bounded-depth Frege lower bounds and the extension-free clausal collapse $\mathrm{DBC}^- \equiv_p \mathrm{DRAT}^- \equiv_p \mathrm{DSPR}^- \equiv_p \mathrm{DPR}^- \equiv_p \mathrm{DSR}^-$ on the native exponent variables $(\mathbf{a}, \mathbf{b})$ (`LowDepthTFNP...` Thm 4A, `arXiv:2612.13640`).

### Proof

**Proof of (1).**
Immediate from $N_i N_j = 0$, which collapses $U_1^{n_1} \cdots U_k^{n_k} x_0 = x_0 + \sum_{i=1}^k n_i N_i x_0$ to degree $1$. An unsatisfiable linear system over $\mathbb{F}$ yields $1 = 0$ as a degree-$1$ linear combination.

**Proof of (2).**
Set $s := n + 2m$ and $W := \bigoplus_{\ell=1}^s W_\ell \cong \Q^{4s}$ with coordinates $(u_\ell, v_\ell, w_\ell, \lambda_\ell)$ on $W_\ell$. As in `DynamicalMordellLangUnipotentManinCrossover` Thm 2(2), define $N_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell) = (w_\ell, \lambda_\ell, 0, 0)$ and $M_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell) = (v_\ell, 0, \lambda_\ell, 0)$ on $W_\ell$ (zero on $W_{\ell'}$, $\ell' \neq \ell$), and set $U_\ell := I + N_\ell$, $V_\ell := I + M_\ell \in \mathrm{UT}_{4s}(\Z)$. Each has rank $2$, individual nilpotency index $2$, joint nilpotency index $3$, and on $x_0 := \bigoplus_{\ell=1}^s (0, 0, 0, 1)$,
$$\Bigl(\prod_{\ell=1}^s U_\ell^{a_\ell} V_\ell^{b_\ell}\Bigr) x_0 \;=\; \bigoplus_{\ell=1}^s (a_\ell b_\ell,\; a_\ell,\; b_\ell,\; 1).$$
Define $Z^{\mathrm{unbox}}_\varphi \subset \A^{4s}$ by the following **affine linear** equations in $(u_\ell, v_\ell, w_\ell, \lambda_\ell)$:
- *Boolean blocks* ($i = 1, \dots, n$): $v_i - w_i = 0$ and $u_i - v_i = 0$ (yielding $a_i - b_i = 0$ and $a_i b_i - a_i = 0$);
- *Clause blocks* (for each clause $r = 1, \dots, m$, with $\ell_1 = n + 2r - 1$, $\ell_2 = n + 2r$, and $\hat{v}(\ell_{r,j}) := v_i$ if $\ell_{r,j} = x_i$ else $1 - v_i$):
  $$v_{\ell_1} = 1 - \hat{v}(\ell_{r,1}), \quad w_{\ell_1} = 1 - \hat{v}(\ell_{r,2}), \quad v_{\ell_2} = u_{\ell_1}, \quad w_{\ell_2} = 1 - \hat{v}(\ell_{r,3}), \quad u_{\ell_2} = 0.$$
Substituting $(u_\ell, v_\ell, w_\ell, \lambda_\ell) = (a_\ell b_\ell, a_\ell, b_\ell, 1)$ gives the generators of $\mathcal{U}^{\mathrm{unbox}}_\varphi$:
$$a_i - b_i, \quad a_i b_i - a_i \quad (1 \le i \le n),$$
$$A_{r,1} := a_{\ell_1} - (1 - \tilde{\ell}_{r,1}), \quad B_{r,1} := b_{\ell_1} - (1 - \tilde{\ell}_{r,2}), \quad A_{r,2} := a_{\ell_2} - a_{\ell_1} b_{\ell_1}, \quad B_{r,2} := b_{\ell_2} - (1 - \tilde{\ell}_{r,3}), \quad E_r := a_{\ell_2} b_{\ell_2},$$
where $\tilde{\ell}_{r,j} = a_i$ (if positive) or $1 - a_i$ (if negated).

- *Zero locus:* Over any $\overline{\mathbb{F}}$, $a_i = b_i$ and $a_i^2 - a_i = 0$ force $a_i \in \{0, 1\}$, and $0 = E_r = a_{\ell_2} b_{\ell_2} = (1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3})$ holds for all $r$ iff $(a_1, \dots, a_n)$ satisfies $\varphi$.
- *Lower bound:* Define $\sigma : \mathbb{F}[\mathbf{a}, \mathbf{b}] \to \mathbb{F}[x_1, \dots, x_n]$ by $\sigma(a_i) = \sigma(b_i) = x_i$, $\sigma(a_{\ell_1}) = 1 - \tilde{\ell}_{r,1}(x)$, $\sigma(b_{\ell_1}) = 1 - \tilde{\ell}_{r,2}(x)$, $\sigma(a_{\ell_2}) = (1 - \tilde{\ell}_{r,1}(x))(1 - \tilde{\ell}_{r,2}(x))$, and $\sigma(b_{\ell_2}) = 1 - \tilde{\ell}_{r,3}(x)$. Every variable maps to a polynomial of degree $\le 2$, and $\sigma$ sends every generator of $\mathcal{U}^{\mathrm{unbox}}_\varphi$ either to $0$ or to a generator of $\mathcal{P}_\varphi$. Applying $\sigma$ to any degree-$d$ NS or PC refutation of $\mathcal{U}^{\mathrm{unbox}}_\varphi$ yields a degree-$\le 2d$ NS or PC refutation of $\mathcal{P}_\varphi$, proving $\deg_{\mathrm{NS/PC}}(\mathcal{U}^{\mathrm{unbox}}_\varphi) \ge \frac{1}{2}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi)$.
- *Upper bound:* Every generator of $\mathcal{P}_\varphi$ (in the variables $a_1, \dots, a_n$) is an explicit low-degree combination of generators of $\mathcal{U}^{\mathrm{unbox}}_\varphi$:
  $$a_i^2 - a_i \;=\; a_i(a_i - b_i) + (a_i b_i - a_i) \qquad (\text{degree } 2),$$
  $$(1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3}) \;=\; E_r - b_{\ell_2} A_{r,2} - a_{\ell_1} b_{\ell_1} B_{r,2} - (1 - \tilde{\ell}_{r,3}) b_{\ell_1} A_{r,1} - (1 - \tilde{\ell}_{r,3})(1 - \tilde{\ell}_{r,1}) B_{r,1} \qquad (\text{degree } 3).$$
  Thus in PC, deriving all $a_i^2 - a_i$ and clause polynomials takes degree $\le 3$, after which any degree-$d$ PC refutation of $\mathcal{P}_\varphi$ runs verbatim, giving $\deg_{\mathrm{PC}}(\mathcal{U}^{\mathrm{unbox}}_\varphi) \le \max(3, \deg_{\mathrm{PC}}(\mathcal{P}_\varphi))$. In NS, substituting the degree-$2$ and degree-$3$ identities into $1 = \sum_i P_i(a)(a_i^2 - a_i) + \sum_r Q_r(a) C_r(a)$ preserves the maximum degree $d$ (for $d \ge 3$), since $\deg(a_i^2 - a_i) = 2$ and $\deg(C_r) = 3$.

**Proof of (3).**
Taking sparse 3-CNFs ($m = O(n)$, hence $2s = O(n)$ variables) from Alekhnovich–Razborov / Ben-Sasson–Impagliazzo gives $\deg_{\mathrm{PC}}(\mathcal{U}^{\mathrm{unbox}}_\varphi) = \Omega(n)$, and Impagliazzo–Pudlák–Sgall gives PC size $\exp(\Omega(d^2 / (2s))) = \exp(\Omega(n))$. Tseitin 3-CNFs (Buss–Grigoriev–Impagliazzo–Pitassi) give the characteristic separation. Over $\{0, 1\}^{2s}$, every equation in $\mathcal{U}^{\mathrm{unbox}}_\varphi$ depends on at most $3$ variables, so its native-variable CNF encoding has width $\le 3$ and obeys `LowDepthTFNP...` Thm 4A (`arXiv:2612.13640`). $\square$

---

## Theorem D: Effective Hodge-Ring Enumeration on Curves in Moduli Spaces and the Unified Four-Layer Complexity Stratification of $E^M$

**Dependency Status:**
- **Part (1):** **CONDITIONAL ON ALPÖGE (2026) / GOEL `thm:alpoge_inputs`(6)** (combined with the unconditional André $\Delta^0_1$ collapse of `sec08` `thm:andre_delta01_collapse`(1)).
- **Part (2):** **UNCONDITIONAL** for Layers 1, 2, 4, and the Skolem-hardness of Layer 3; **CONDITIONAL ON ALPÖGE `(1a)+(4)` ONLY** for the Layer 3 upper bound (`(2)` and `(3)` removed unconditionally by Theorem A).

### Statement

**Part (1) (Effective Rational & $S$-Integral Hodge-Ring Enumeration on Curves in Moduli Spaces).**
Let $B/k$ be an effectively presented smooth projective curve over a number field $k$, carrying an effectively presented abelian scheme $\mathcal{A} \to B$ (such as a Hodge-generic curve $B \subset \MM_3(K, -2)$ in `sec09` `thm:vojta-non-stabilization`, or a modular/Shimura curve in $\mathcal{A}_g$).
1. *(Genus $g(B) \ge 2$ — Rational fibers.)* Conditional on Alpöge `thm:alpoge_inputs`(6)(ii) (Effective Mordell), an explicit algorithm enumerates the entire finite set $B(k)$ and computes the exact Hodge ring $\Hdg^{2p}(A_z)$ (for all $p \ge 1$) of every fiber $A_z$ ($z \in B(k)$), together with an explicit upper bound on $\max_{z \in B(k)} h_{\mathrm{Fal}}(A_z)$, making `sec09` `thm:vojta-non-stabilization`(1) at $r = 1$ completely effective.
2. *(Hyperbolic affine curves $2g(B) + |D_\infty| > 2$ — $S$-integral fibers.)* For any finite set of places $S \subset M_k^0$, conditional on Alpöge `thm:alpoge_inputs`(6)(i) (Effective Siegel), an explicit algorithm enumerates the entire finite set $B^\circ(\cO_{k, S})$ and computes the exact Hodge ring $\Hdg^{2p}(A_z)$ of every $S$-integral fiber $z \in B^\circ(\cO_{k, S})$.

**Part (2) (Unified Four-Layer Complexity Stratification on a Single Fixed Abelian Variety $E^M/\Q$).**
Fix $E/\Q : y^2 = x^3 - 2$ (non-CM, with infinite-order point $P_0 = (3, 5) \in E(\Q)$) and $A = E^M$. Across static cohomological, static arithmetic, single-map dynamical, and multi-parameter/constrained layers on the *same* fixed abelian variety $E^M$, the exact logical, Weihrauch, and Reverse-Mathematics complexities stratify into four sharp tiers:

| Layer on Fixed $E^M/\Q$ | Problem | Arith. / Comp. | Weihrauch | Rev. Math. | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Static Hodge / Cohomology** | $\Hdg^{2p}(E^M)$, $\NS(E^M)$ (`sec08` `thm:andre_delta01_collapse`) | $\mathbf{P} \subset \Delta^0_1$ | $\mathsf{id}$ | $\mathrm{RCA}_0$ | **Unconditional** |
| **2. Static Mordell–Weil Lattice** | $E^M(F)_{\tors}$, $r_\Gamma$, $\Lambda_\Gamma$ (**Theorem A**) | $\Delta^0_1$ | $\mathsf{id}$ | $\mathrm{RCA}_0$ | **Unconditional** (`(2)–(3)` removed!) |
| **3. Single-Endomorphism DML ($k=1$)** | $\cN(\Phi + c, P, X)$ (Goel `thm:main1` + **Theorem A**) | Skolem-hard; $\Delta^0_1$ cond. | $\mathsf{id}$ (cond.) | $\mathrm{RCA}_0$ (cond.) | Lower: **Uncond.**; Upper: **Cond. `(1a)+(4)` only** |
| **4. Constrained Quadratic / $k=9$ Unipotent** | Ample forcing on $\NS(E^M)$ (`sec08` `thm:abelian_intrinsic_forcing`) & $k=9$ unipotent DML (Goel `thm:main2`(c)) | $\Sigma^0_1$-complete | $\chi_{\emptyset'} <_{\mathrm{W}} \mathrm{LPO}$ | $\mathrm{RCA}_0 + \exists\emptyset'$ | **Unconditional** |

### Proof

**Proof of Part (1).**
Choose an explicit birational plane model $G(X, Y) = 0$ of $B/k$ (computing its finitely many singular and infinite points via `(P2)`–`(P3)`). Applying `thm:alpoge_inputs`(6)(ii) (for $g(B) \ge 2$) or `(6)(i)` (for $2g(B) + |D_\infty| > 2$ and $S$-integral points) yields an explicit height bound $\max(h(x), h(y)) \le H_{\max}$, whence Primitive `(P4)` enumerates the entire finite set $B(k)$ (resp. $B^\circ(\cO_{k, S})$). For each enumerated point $z$, specialize the abelian scheme $\mathcal{A} \to B$ to obtain an explicit projective presentation of $A_z/k$, and run André's unconditional $\Delta^0_1$ decision procedure (`sec08` `thm:andre_delta01_collapse`(1), $\Hdg^{2p}(A_z) = \mathrm{Mot}^{2p}(A_z) \in \Pi^0_1 \cap \Sigma^0_1$) on an explicit basis of $H^{2p}(A_z(\mathbb{C}), \Q)$ to output $\Hdg^{2p}(A_z)$.

**Proof of Part (2).**
Combines `sec08` Theorems `thm:andre_delta01_collapse`, `thm:weihrauch_15node`(3), and `thm:abelian_intrinsic_forcing` with Goel `thm:main1`, `thm:main2`(c), and our Theorem A(1). $\square$

---

## Killed / Discarded Ideas (Epistemic Hygiene Audit)

1. **Real-Precision Minkowski–Cramer Certification of Numerical Hodge Rank (`02_numerical_hodge.md` $\times$ Appendix C):**
   *Why killed:* On integral cohomology $H^{2p}(X, \Z)$, the Hodge–Riemann intersection pairing $Q_{\mathrm{HR}}(z_i, z_j) \in \Z$ is already exact integer-valued, so real-precision Minkowski–Cramer approximation is unnecessary; conversely, for transcendental period matrices $\Omega \in \mathbb{H}_{\mathrm{comp}}$, Picard rank $\rho(E_i \times E_\tau)$ is $\mathrm{LPO}'$-complete (`sec08` `thm:weihrauch_15node`(2)), forbidding any uniform precision bound.
2. **$\mathrm{WKL}_0$-Separation from Alpöge's Ackermannian Bounds (`thm:alpoge_inputs` $\times$ `sec08` `thm:omega_nogo_witness_growth`):**
   *Why killed:* Every Ackermann bound in Goel's `thm:alpoge_inputs` (`(1a)` $\ack(17, \cdot)$, `(1b)` $\ack(18, \cdot)$, `(2)` $\ack(32, \cdot)$, `(3)` $\ack(6, \cdot)$) has a **fixed** first argument $m$. Every fixed-row Ackermann function $\ack(m, \cdot)$ is **primitive recursive** (Grzegorczyk level $\mathcal{E}_{m+2} \subset \mathrm{PR}$), so these bounds do *not* witness super-PR growth and do *not* separate $\mathrm{WKL}_0$!
3. **Super-Exponential Blowup of `law_prod` in Segre Iteration (Appendix A `prop:segre_logforms`):**
   *Why killed as a standalone theorem:* While iterating `prop:segre_logforms`(4) $N$ times on $A \times \G_m^N$ multiplies the number of subtraction-law tuples by $9(r_1+1)^2$ per step (giving $\sim 3^{N^2}$ tuples and inflating $s_0$ in Appendix B), this is a routine parameter-counting observation rather than a deep theorem.
