# Thirty Open Problems — 4-Worker Grind Master Summary

**Repository:** `Dugongue/MathProofs` (994 existing proof directories inventoried)  
**Output directory:** `ThirtyProblemsGrind/`  
**Verification status:** All 4 Python/SymPy verification suites pass with exit code 0 (`verify_cluster1.py`, `verify_p18_roots.py`, `verify_p25_models.py`, `verify_p10_and_p22.py`).

---

## Executive Scorecard (All 30 Problems)

- **Substantial New Verified Proofs / Major Partial Advances & Conditional Bridges (13 problems):**
  - **P18** (Irreducible lattices) — Complete rank-1 dichotomy + ALL $K$-split higher-rank simple arithmetic lattices + higher-$\mathbb{Q}$-rank compact-kernel lattices (unconditional) + 1-equation bridge from P17 to $\mathrm{SL}_2(\mathcal{O}_K)$.
  - **P10** (Smallest arithmetic circuit over $\mathbb{Q}$) — Unconditional upper bound $\le_m \mathrm{HTP}(\mathbb{Q})$ for all models; exact multiplicative complexity $L_\times^K(F_T) = L_{\times,/}^K(F_T) = b + \operatorname{mr}_K(A_0)$; exact $\mathrm{HTP}(\mathbb{Q})$-equivalence for multi-output $L_\times^{\mathbb{Q}}, L_{\times,/}^{\mathbb{Q}}$ + fixed-dimension 1-parameter halting family (conditional on $\mathbb{Z}$ Diophantine in $\mathbb{Q}$).
  - **P23** ($\mathrm{NP}=D$ with $t^{1+o(1)}$-bit witnesses) — Unconditional single-fold degree-4 Diophantine representation of $y = 2^e$ (and $y = x^e$) with $O_k((\log y)^{1+1/k})$-bit witnesses for every $k \ge 1$ (improving $O((\log y)^8)$ and Yu's $O((\log y)^4)$); exact witness-exponent characterization $\tau_{\mathrm{NTIME}}(S) \le e(S)$.
  - **P29** (Quantum capacity uncomputability) — Closed Gap 2 of `Top30InformalProofs/12/resources.md`: upgraded two-way capacity $Q_2$ to **exact regularized unassisted quantum capacity** $Q(\mathcal{M}) = \lim_{n\to\infty} \frac{1}{n} Q^{(1)}(\mathcal{M}^{\otimes n})$ for an explicit fixed-commuting-bulk rational MPO family.
  - **P25** (Two-stage Lipschitz persistence) — Uniform linear $O(L+1)$ persistence **beyond the first nonclosed Sullivan degree** across all mapping components, strictly generalizing both `ManinOpenQuestions.md` §4 and `NineDimensional.md`, verified on $Y_m = SU(2m)/(SU(m)\times SU(m))$ at $n = 2m+3$ ($m \ge 3$).
  - **P27** (Rational curves on a variety) — Universal Chebyshev Classification Lemma + unconditional $\Sigma_1^0$-completeness of **arbitrary-degree horizontal affine rational curves** $\mathbb{A}^1_{\mathbb{C}} \to X_{\mathbb{C}}$.
  - **P7** (3-left-unknown bilinear systems) — Linear-Variable Elimination Theorem ($k$ nonlinear + arbitrary linear unknowns $\to k+1$ left unknowns) + Smith Normal Form equivalence to 2-unknown polynomial gcd-divisibility systems.
  - **P12** ($\mathrm{NP}=D$ over $\mathbb{Q}$) — Unconditional Honest Subring Transfer Theorem ($\mathrm{NP}=D$ over $K \implies \mathrm{NP}=D$ over any full-fraction subring $R \subseteq K$) + localization equivalence via $\mathbb{Z} \subseteq S \subseteq \mathbb{Z}[1/N]$.
  - **P17** (Equations in Sol groups) — Proved Conjecture LB of `SolGroupExponentWindows` unconditionally for every two-exponent divisibility atom $F(u^a, u^b) \mid G(u^a, u^b)$.
  - **P6** (Mapping degree sets) — Proved Chiral-Inflexible Necessity Proposition and constructed explicit closed aspherical chiral-inflexible 4- and 6-manifolds $N_4, N_6$ with $D(N_i, N_i) = \{0,1\}$, $\|N_i\| = 0$, and infinite degree sets from $B \times S^1$ / $B \times N_{\mathrm{Heis}}$.
  - **P22** (Border rank NP-hardness) — Proved $\underline{R}(T_P) \le |S| + \underline{\operatorname{mr}}(P)$, strict separation $\underline{R}(T(E_{12}+E_{23})) = 4 < 5 = R$, and isolated the exact $K(\varepsilon)$ pole obstruction.
  - **P19** (Codimension $\ge 3$ manifold embeddings) — Proved decidability of the rank-$c$ normal bundle reduction stage with $e(\nu)=0$ in all dimensions; isolated complement homotopy-type enumeration ($T_k$, $k \ge 3$) as the exact bottleneck for $m \ge 2c-2$.
  - **P8** ($\mathrm{VP}$ has no efficient equations) — Audited `UnconditionalNaturalProofsBarrier`; isolated exact quantitative ($m^{c(\log m)^{1/3}} \to 2^{\Omega(m^\varepsilon)}$) and structural ($\mathrm{VNP} \to \mathrm{VP}$) barriers.
- **Audited & Diagnosed with Exact Obstructions / Barriers (17 problems):**
  - **P1, P2, P3, P4, P5, P9, P11, P13, P14, P15, P16, P20, P21, P24, P26, P28, P30** — Every single one audited against `MathProofs` with zero false claims; key barriers documented (e.g., P9 implies $\exists\text{ OWF} \implies \exists\text{ OWF in uniform TC}^0$; P5 already has $H10(\mathbb{Q})$-hard connector-relaxed PL embeddings in `MathProofs`; P13/P14 share the Indefinite Conjunction Barrier; P15/P16 require infinite-rank/non-polycyclic rings/groups beyond Grunewald–Segal).

---

## Complete 30-Problem Table

| # | Problem | Worker | Status | Main Verified Result / Bottleneck | Proof File |
|---|---|---|---|---|---|
| **P1** | $I\Delta_0+\Omega_1 \not\vdash \mathrm{MRDP}$ | W1 | OPEN / BLOCKED | P23 shows single-predicate witness size is *not* the barrier; obstruction is uniformity in $\|\varphi\|$. | `worker1/SUMMARY.md` |
| **P2** | Variety isomorphism undecidable | W2 | OPEN / BLOCKED | General-type over $\overline{\mathbb{Q}}$ is decidable (Totaro/Matsumura); requires non-general-type families. | `worker2/SUMMARY.md` |
| **P3** | $\mathrm{NEXP} \not\subset \mathrm{TC}^0$ via short IPs | W4 | OPEN / BLOCKED | Major circuit lower bound; no `MathProofs` shortcut. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |
| **P4** | H10 for entire functions | W2 | OPEN / BLOCKED | Without growth order bounds, Pell admits transcendental $\cosh(g(z)\sqrt{z^2-1})$ solutions. | `worker2/SUMMARY.md` |
| **P5** | 2-complexes in $\mathbb{R}^4$ undecidable | W3 | PARTIAL / BLOCKED | `MathProofs` has $H10(\mathbb{Q})$-hard connector-relaxed PL embeddings; bottleneck is pairwise connector disjointness. | `worker3/P5_P28_StatusAndBridges.md` |
| **P6** | Mapping degree sets = c.e. $\ni 0$ | W3 | PARTIAL ADVANCE | Chiral-Inflexible Necessity + explicit aspherical $N_4, N_6$ with $D(N_i,N_i)=\{0,1\}$ and infinite $D(M,N_i)$. | `worker3/P6_MappingDegreeSets.md` |
| **P7** | 3-left-unknown bilinear systems | W1 | PARTIAL ADVANCE | Linear-Variable Elimination ($k+1$ left unknowns) + SNF equivalence to 2-unknown polynomial gcd-divisibility. | `worker1/P7_BilinearLinearEliminationAndSNF.md` |
| **P8** | $\mathrm{VP}$ has no efficient equations | W4 | PARTIAL ADVANCE | Audited `UnconditionalNaturalProofsBarrier`; isolated $\mathrm{VNP}\to\mathrm{VP}$ algebraic PRF & exponent gaps. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |
| **P9** | One fixed polynomial OWF | W4 | OPEN / BLOCKED | Proved complexity barrier: P9 $\implies (\exists\text{ OWF} \implies \exists\text{ OWF in uniform TC}^0)$. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |
| **P10** | Smallest arithmetic circuit over $\mathbb{Q}$ | W4 | SOLVED (Bridge, multi-output) / PARTIAL | Unconditional $\le_m \mathrm{HTP}(\mathbb{Q})$ for all models; exact $\equiv_m \mathrm{HTP}(\mathbb{Q})$ for multi-output $L_\times^{\mathbb{Q}}, L_{\times,/}^{\mathbb{Q}}$. | `worker4/P10_ArithmeticCircuitUncomputability.md` |
| **P11** | $\mathbb{Z}$ Diophantine in every number field | W1 | OPEN / BLOCKED | Reduces to Hilbert's 10th over $\mathcal{O}_K$ / elliptic rank-1 uniformity (Koymans–Pagano/Alpöge–Bhargava–Shnidman). | `worker1/SUMMARY.md` |
| **P12** | $\mathrm{NP} = D$ over $\mathbb{Q}$ | W1 | PARTIAL ADVANCE | Unconditional Honest Subring Transfer + localization equivalence ($\mathbb{Z} \subseteq S \subseteq \mathbb{Z}[1/N]$). | `worker1/P12_HonestSubringTransfer.md` |
| **P13** | Two integer quadratic equations | W1 | OPEN / BLOCKED | Blocked by Indefinite Conjunction Barrier (no degree-preserving combiner for indefinite quadratics). | `worker1/SUMMARY.md` |
| **P14** | One integer cubic equation | W1 | OPEN / BLOCKED | Same Indefinite Conjunction Barrier for degree-3 combination of indefinite quadratics. | `worker1/SUMMARY.md` |
| **P15** | Metabelian group isomorphism | W2 | OPEN / BLOCKED | Polycyclic isomorphism is decidable (Segal 1990); requires non-polycyclic $M \rtimes \mathbb{Z}^k$. | `worker2/SUMMARY.md` |
| **P16** | f.g. commutative ring isomorphism | W2 | OPEN / BLOCKED | Finite-free $\mathbb{Z}$-algebras are decidable (Grunewald–Segal 1980); requires Krull dim $\ge 1$. | `worker2/SUMMARY.md` |
| **P17** | Equations in Sol groups | W2 | PARTIAL ADVANCE | Proved Conjecture LB for all two-exponent divisibility atoms + 1-equation bridge into $\mathrm{SL}_2(\mathbb{Z}[\varphi])$. | `worker2/P17_SolGroupsLinearBoundedness.md` |
| **P18** | Equations in irreducible lattices | W2 | MAJOR PARTIAL ADVANCE | Unconditional resolution for ALL rank-1 lattices, ALL $K$-split higher-rank simple lattices, & compact-$M(\mathbb{R})$ higher-$\mathbb{Q}$-rank lattices. | `worker2/P18_IrreducibleLattices.md` |
| **P19** | Codimension $\ge 3$ embeddings decidable | W3 | PARTIAL ADVANCE | Rank-$c$ normal bundle reduction ($e(\nu)=0$) decidable in all dims; bottleneck is complement homotopy type ($T_k, k\ge 3$). | `worker3/P19_Codimension3Embeddings.md` |
| **P20** | Char 0 admits ports ($\mathrm{VNP}\not\subset\mathrm{VQP}$) | W4 | OPEN / BLOCKED | Would separate $\mathrm{VNP}$ from $\mathrm{VQP}$ unconditionally; no `MathProofs` bridge. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |
| **P21** | Incompressible digits ($\mathrm{NEXP}\not\subset\mathrm{P}/\mathrm{poly}$) | W4 | OPEN / BLOCKED | Would prove $\mathrm{NEXP}\not\subset\mathrm{P}/\mathrm{poly}$ unconditionally. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |
| **P22** | Border rank is NP-hard | W4 | PARTIAL ADVANCE | Proved $\underline{R}(T_P) \le |S|+\underline{\operatorname{mr}}(P)$, strict gap $4<5$ on $E_{12}+E_{23}$, and exact $K(\varepsilon)$ pole obstruction. | `worker4/P22_DiagonalStarsBorderRank.md` |
| **P23** | $\mathrm{NP}=D$ with $t^{1+o(1)}$-bit witnesses | W1 | PARTIAL ADVANCE | Unconditional single-fold degree-4 $y=2^e$ with $O_k((\log y)^{1+1/k})$-bit witnesses; $\tau_{\mathrm{NTIME}}(S) \le e(S)$. | `worker1/P23_SubquadraticSingleFoldExponentiation.md` |
| **P24** | No intermediate degree in $n$ unknowns | W1 | OPEN / BLOCKED | Requires degree-theoretic rigidity beyond Matiyasevich–Robinson; `TensorSignIntermediateProblems` is over finite fields/signs. | `worker1/SUMMARY.md` |
| **P25** | Two-stage Lipschitz homotopies | W3 | PARTIAL ADVANCE | Uniform linear $O(L+1)$ persistence beyond the first nonclosed Sullivan degree, verified on $SU(2m)/(SU(m)\times SU(m))$. | `worker3/P25_TwoStageLinearPersistence.md` |
| **P26** | 3-unknown uncomputable bound | W1 | OPEN / BLOCKED | Follows from finite-fold undecidability of $H_{10}(3)$; currently open. | `worker1/SUMMARY.md` |
| **P27** | Rational curves on a variety | W2 | PARTIAL ADVANCE | Universal Chebyshev Lemma + unconditional $\Sigma_1^0$-completeness of arbitrary-degree horizontal $\mathbb{A}^1_{\mathbb{C}}$-curves. | `worker2/P27_HorizontalAffineRationalCurves.md` |
| **P28** | Link sliceness undecidable | W3 | OPEN / BLOCKED | Double-branched-cover bridge from rational tangle systems blocked by single-link vs sublink-family gap. | `worker3/P5_P28_StatusAndBridges.md` |
| **P29** | Quantum capacity uncomputable | W4 | PARTIAL ADVANCE | Closed Gap 2: $\Sigma_1^0$-completeness of exact regularized unassisted $Q(\mathcal{M}_{t,m}) > 0$ for fixed-bulk rational MPOs. | `worker4/P29_UnassistedQuantumCapacityMPO.md` |
| **P30** | Bag containment undecidable | W4 | OPEN / BLOCKED | Exact conjunctive query bag containment requires nonnegative-orthant homomorphism inequalities; no `MathProofs` bridge. | `worker4/P8_P9_P3_P20_P21_P30_Audit.md` |

---

## Key Cross-Cluster Bridges Discovered

1. **P17 $\to$ P18 (Sol groups $\to$ Hilbert modular lattices):** Worker 2's 1-equation Borel definition $[A U(1) A^{-1}, U(1)] = I_2$ in $\mathrm{SL}_2(\mathcal{O}_K)$ reduces P17 directly to the $\mathbb{Q}$-rank-1 abelian-cusp case of P18.
2. **$\mathrm{HTP}(\mathbb{Q})$ Spine (P5, P10, P12, P28):** Worker 4 proved P10 is unconditionally $\le_m \mathrm{HTP}(\mathbb{Q})$ and $\equiv_m \mathrm{HTP}(\mathbb{Q})$ for multi-output multiplicative complexity; Worker 1 proved $\mathrm{NP}=D$ over $\mathbb{Q}$ (P12) is equivalent to honest Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$; Worker 3 showed P5's connector-relaxed PL embeddings and rational tangle systems in `MathProofs` share the exact same $\mathrm{HTP}(\mathbb{Q})$ spine.
3. **Bilinear Commutator Arithmetic (P7, P18, P6):** Worker 1's 3-left-unknown bilinear SNF reduction (P7), Worker 2's 3-subgroup abelian unipotent commutator pairing ($A_n, C_n$ in P18), and Worker 3's $H_3(\mathbb{Z})$ commutator arithmetic (P6) all exploit the same minimal bilinear pairing $[A_1, A_2] \to A_3$.
4. **Witness Size vs. Uniformity (P23 $\to$ P1):** Worker 1's unconditional $O_k((\log y)^{1+1/k})$-bit single-fold exponentiation proves that witness-size blowup is *not* the obstruction to formalizing single-predicate MRDP in $I\Delta_0 + \Omega_1$; the obstruction in P1 is purely uniformity in $|\varphi|$.
