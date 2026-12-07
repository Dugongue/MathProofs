# Cluster 3 Summary: Topology, Embeddings, Mapping Degrees, Homotopy & Link Sliceness

**Worker:** 3 of 4  
**Output directory:** `ThirtyProblemsGrind/worker3\`

---

## Status Table

| Problem | arXiv | Status | Key `MathProofs` Machinery Used | New Verified Results | Exact Remaining Bottleneck |
|---|---|---|---|---|---|
| **P5**: Embedding 2-complexes in $\mathbb{R}^4$ is undecidable | `2408.12681` | **PARTIAL ADVANCE / BLOCKED** | `FourDimensionalComplexEmbeddings` (`EdgeIncidence.md`, `LinkGadgets.md`, `PinnedGates.md`); `FourDimensionalEmbeddingConnectors` (`Alternative.md`, `ConnectorReduction.md`, `Geometry.md`); `RationalDiophantinePLEmbedding` | Complete audit of the Heisenberg-complement connector-relaxed $H10(\mathbb{Q})$ reduction vs. ordinary PL embeddability ([P5_P28_StatusAndBridges.md](P5_P28_StatusAndBridges.md)) | Simultaneous pairwise disjointness of attached genus-1 connectors in 4-space (eliminating transverse 0-dim intersections across arbitrary circuit wires without hitting the anchor). |
| **P6**: Mapping degree sets are exactly the c.e. sets containing $0$ | `2303.11922` | **PARTIAL ADVANCE** | `ManinTop20/ManinGeometry.md` §1–2, `ManinPersistenceAndDegrees.md` §4, `ManinOpenQuestions.md` §3, §5 | Proved Chiral-Inflexible Necessity ($D(M)=D(N)=\{0,1\}$, $\|N\|=0$); constructed explicit smooth aspherical chiral-inflexible 4- and 6-manifolds $N_4, N_6$ (with $b_1(P)=1$) having $D(N,N)=\{0,1\}$ yet infinite $D(M,N)$ ([P6_MappingDegreeSets.md](P6_MappingDegreeSets.md)) | Coupling an inhomogeneous unit pin $V=1$ to the *same* nonzero-degree base class that leaves a Diophantine degree $d$ free (aspherical route), or eliminating Postnikov torsion dilations on a non-formal pinned target (simply connected route). |
| **P19**: Embedding closed simply connected manifolds in codim $\ge 3$ is decidable | `1812.09413` | **PARTIAL ADVANCE / OPEN** | `ImmersionCutoffExtensions/ClosedEmbeddings.md` (B1–B3), `EmbeddingsWithBoundary.md`, `ManinTop20/ManinOpenQuestions.md` §1, §6 | Synthesized Browder–Casson–Sullivan–Wall reduction; proved decidability of the rank-$c$ normal bundle reduction stage with $e(\nu)=0$ in every dimension via rational H-space fiber $SO/SO(c)$ ([P19_Codimension3Embeddings.md](P19_Codimension3Embeddings.md)) | Controlling/enumerating complement homotopy types $C$ (equivalently Goodwillie–Weiss stages $T_k, k \ge 3$) outside the metastable range ($m \ge 2c-2$), where Lambrechts–Stanley no longer fixes $C_{\mathbb{Q}}$ uniquely. |
| **P25**: Homotopies into two-stage spaces stay Lipschitz-controlled | `2505.16907` | **PARTIAL ADVANCE** | `ManinTop20/ManinNewProofs.md` §5, `ManinPersistenceAndDegrees.md` §3, `ManinOpenQuestions.md` §4, `ProductLipschitzPersistence/NineDimensional.md` | **New Unified Theorem:** Uniform linear $C(X,Y,r)(L+1)$ persistence across *all* mapping components for arbitrary finite $n$-complexes $X$ and two-stage targets $Y$ with $H^*(X)=0$ on $V_0 \cup W_{<n}$ and $d|_{W_n}$ injective mod $\Lambda^{\ge 2} V_0 \cdot \Lambda V$; strictly generalizes both `ManinOpenQuestions.md` §4 and `NineDimensional.md`; covers $SU(2m)/(SU(m)\times SU(m))$ at $n=2m+3$ for all $m\ge 3$ and $S^3\times S^3\times S^3 \to (SU(6)/(SU(3)\times SU(3)))^k$ ([P25_TwoStageLinearPersistence.md](P25_TwoStageLinearPersistence.md), [verify_p25_models.py](verify_p25_models.py)) | Sub-top nonclosed generators $w' \in W_{<n}$ with $H^{|w'|}(X)\neq 0$ or $H^{|v|}(X)\neq 0$ ($v\in V_0$), where radial contraction leaves an $O(R^{|w'|+1})$ primitive in degree $<n$ that top-simplex bubbles cannot cancel. |
| **P28**: Link sliceness is undecidable | `2512.21825` | **OPEN / BLOCKED** | `SimultaneousSurgeryAndTangles/README.md`, `SurgeryTrichotomy/README.md` | Identified double-branched-cover bridge from $H10(\mathbb{Q})$-hard rational tangle systems to rational homology 4-ball bounding ([P5_P28_StatusAndBridges.md](P5_P28_StatusAndBridges.md)) | Translating simultaneous existential tangle/surgery constraints on a family of sublinks into sliceness of a single link $L \subset S^3$. |

---

## Files Produced
- [SUMMARY.md](SUMMARY.md) — This overview.
- [P25_TwoStageLinearPersistence.md](P25_TwoStageLinearPersistence.md) — Full proof of the unified uniform linear persistence theorem beyond the first nonclosed Sullivan degree.
- [verify_p25_models.py](verify_p25_models.py) — Python script verifying the Cartan/Sullivan models of $SU(2m)/(SU(m)\times SU(m))$ ($m=3,4,5$) and Condition (2) at $n = 2m+3$.
- [P6_MappingDegreeSets.md](P6_MappingDegreeSets.md) — Chiral-inflexible necessity, explicit aspherical chiral-inflexible targets $N_4, N_6$ with infinite $D(M, N)$, and exact remaining bottleneck.
- [P19_Codimension3Embeddings.md](P19_Codimension3Embeddings.md) — Browder–Casson–Sullivan–Wall reduction, decidability of the $e=0$ normal-bundle stage, and exact $T_3$ / complement-homotopy bottleneck.
- [P5_P28_StatusAndBridges.md](P5_P28_StatusAndBridges.md) — Verified audit of P5 and P28 machinery, bridges, and bottlenecks.

---

## Cross-Cluster Insights (for Workers 1, 2, 4)
1. **Heisenberg commutator arithmetic (`H_3(Z)`)** appears as a universal bridge across P5 (`FourDimensionalEmbeddingConnectors/Alternative.md`), P6 (`N_6` in `P6_MappingDegreeSets.md`), and nilmanifold persistence (`ManinFourProblems`). In all three, $H_3(\mathbb{Z})$ gives exact integral multiplication $[a^x, b^y] = c^{xy}$ once a single central unit $c$ is pinned.
2. **Bhargava–Burungale ($H10(\mathbb{Q})$ c.e.-completeness, arXiv:2611.16130)** is used in `FourDimensionalEmbeddingConnectors`, `RationalDiophantinePLEmbedding`, `SimultaneousSurgeryAndTangles`, and `SurgeryTrichotomy`; any unconditional strengthening of $H10(\mathbb{Q})$ or direct $\mathbb{Z}$-interpretation immediately upgrades those conditional c.e.-completeness results.
3. **Admissible bubble separation (`P25`)**: The trick of restricting sub-top generators $v_0 \in V_0$ to at most one active coordinate-product form $\chi\, dx_1 \wedge \cdots \wedge dx_{|v_0|-1}$ (so $\beta_{v_0} \wedge d\beta_{v_0} = (d\beta_{v_0})^2 = 0$ identically) cleanly decouples top-degree Sullivan corrections from lower-degree differentials whenever $d|_{W_n}$ is injective modulo $\Lambda^{\ge 2} V_0 \cdot \Lambda V$.
