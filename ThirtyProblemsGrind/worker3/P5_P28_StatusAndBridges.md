# P5 & P28: Verified Audit of Existing Machinery, Bridges, and Exact Bottlenecks

---

## 1. P5: Embedding 2-Complexes in $\mathbb{R}^4$ is Undecidable (arXiv:2408.12681)

**Status:** **PARTIAL ADVANCE / BLOCKED** (strong existing `MathProofs` machinery reduces $H10(\mathbb{Q})$ to a connector-relaxed PL embedding problem, leaving simultaneous pairwise disjointness of attached connectors as the sole remaining geometric obstacle).

### Existing Verified `MathProofs` Machinery
1. **Structural reductions (`FourDimensionalComplexEmbeddings/`):**
   - `EdgeIncidence.md` + `check_incidence.py`: Every finite 2-complex has a linear-size PL-embedding-equivalent replacement with at most **3 triangles per edge** (2 per edge always embeds).
   - `Whitney.md`: A graph is a universal gluing interface for 4-embeddable 2-complexes iff it is a forest.
   - `Handles.md`: Complete polynomial-time classification of 4-flat chordal graphs ($\omega \le 6$, every $K_5$ in at most two $K_6$'s) and proof that treewidth $\le 4$ implies 4-flatness (sharp at 5).
   - `LinkGadgets.md`, `PinnedGates.md`, `FirstInputWires.md`, `HopfArrangements.md`: Capped designated-link anchor forcing a universal odd linking scale $\lambda$ across all marked multiplication tori ($xy = \lambda z$), with simultaneous PL witnesses at $\lambda = 1$ and arbitrary first-input sharing.
2. **Arithmetic reduction to connector-relaxed PL embedding (`FourDimensionalEmbeddingConnectors/`):**
   - `Alternative.md`: Replaces the anchor cap by an oriented genus-2 surface whose local complement $U$ has **integer Heisenberg fundamental group** $\pi_1(U) = H_3(\mathbb{Z}) = \langle a, b, c \mid [a, b] = c \rangle$. Every finite collection of disjoint interior circles in $U$ with zero period sum in each group bounds mutually disjoint embedded genus-1 surfaces in $U$.
   - `ConnectorReduction.md` + `ConnectorArithmetic.lean`: Computable many-one reduction from $H10(\mathbb{Q})$ (c.e.-complete via Bhargava–Burungale, arXiv:2611.16130) to the **connector-relaxed PL embedding problem**, where the core $K_0$ embeds, each individual genus-1 connector $W_i$ embeds and avoids the anchor $A_0$, but distinct connectors $W_i, W_j$ may intersect each other and non-anchor core pieces away from their attaching circles.
   - `Geometry.md`: Exact laminar wires between equal-first-input gates, signed second-input constants, and arbitrarily many disjoint graph relator disks cleared by a single orientable cap handle.
3. **High-dimensional companion (`RationalDiophantinePLEmbedding/`):**
   - Proves polynomial-time reduction from $H10(\mathbb{Q})$ to ordinary PL embeddability of $k$-complexes in $\mathbb{R}^d$ for $d \ge 8$ and $\lceil (2d-1)/3 \rceil \le k \le d$ (where general position $2(l+1) < d$ makes simultaneous disjointness automatic).

### Exact Remaining Bottleneck for P5
In dimension $d = 4$, two 2-dimensional PL connectors generically intersect in isolated transverse points (codimension $2 + 2 = 4$). Removing these 0-dimensional intersection points simultaneously across an arbitrary connected arithmetic circuit (where wires connect outputs to inputs and cross between different first-input blocks) without hitting the anchor $A_0$ or violating the abstract incidence pattern is the exact 4-dimensional obstruction. Unlike `Alternative.md` (which embeds disjoint interior surfaces for *free* interior circles in $U$), attaching the connectors to the fixed multiplication tori and pin annuli prevents free ambient isotopy in $U$.

---

## 2. P28: Link Sliceness is Undecidable (arXiv:2512.21825)

**Status:** **OPEN / BLOCKED** (no direct link-sliceness machinery in `MathProofs`; one potential bridge via simultaneous Dehn surgery / rational tangles identified below).

### Inventory & Potential Cross-Directory Bridge
- A repository-wide search confirms zero existing files directly addressing link sliceness or 4-ball concordance.
- **Closest existing machinery (`SimultaneousSurgeryAndTangles/README.md`, `SurgeryTrichotomy/README.md`):**
  - `SimultaneousSurgeryAndTangles` Theorem A(2) & Theorem B(1) prove that simultaneous Dehn surgery on $N$ parallel circles $L_N \subset S^2 \times S^1$ (equivalently, an unknot with $N$ meridians in $S^3$) with $S^3$-tests on pairs and infinite-$H_1$ tests on triples — equivalently, systems of rational tangle equations $N(X_i + X_j) = \text{unknot}$ and $\det N(X_i + X_j + X_k) = 0$ — is $H10(\mathbb{Q})$-hard (c.e.-complete via Bhargava–Burungale).
  - **Double-branched-cover connection:** For a link $L \subset S^3$, if $L$ is (topologically or smoothly) slice in $B^4$, then its double branched cover $\Sigma_2(L)$ bounds a rational homology 4-ball (in particular, $\det(L) = |H_1(\Sigma_2(L))|$ must be a square or $0$, and Casson–Gordon / Fox–Milnor obstructions vanish).
  - **Exact bottleneck:** `SimultaneousSurgeryAndTangles` quantifies existentially over *unknown* rational tangles/slopes across a *family* of sublinks, whereas P28 asks to decide sliceness of a *single* given link $L \subset S^3$. Encoding an undecidable group/Diophantine problem into the sliceness of a single link requires a 4-dimensional concordance gadget (e.g., satellite/infection constructions with controlled $\pi_1(B^4 \setminus \Delta)$ and Casson–Gordon/L$^2$-signature obstructions), which is not currently in `MathProofs`.
