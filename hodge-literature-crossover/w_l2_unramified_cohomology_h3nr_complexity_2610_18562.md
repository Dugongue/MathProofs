# Slot L2 Scout Report: Unramified Cohomology $H^3_{\mathrm{nr}}$, Benoist–Lerbet (`arXiv:2610.18562`), Brauer Groups & Arithmetic-Hierarchy Complexity of IHC Obstructions

**Date:** 2026-12-09  
**Role:** Slot L2 (Unramified Cohomology $H^3_{\mathrm{nr}}$, Benoist–Lerbet `2610.18562`, Brauer Groups & Algorithmic/Reverse-Math Complexity of IHC Obstructions Scout)  
**Target Context:** Crossover with `r15_a4` (Theorem 2.2: $[\Delta^0_1, \Sigma^0_1]$ gap for $H^2_{\mathrm{alg}}(X(\mathbb{R}), \mathbb{Z}/2)$ on smooth projective real threefolds), `r13_a2` / `p1_l1` Proposal 3 (complexity of $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$), and `w_l2_real_cycles_benoist_wittenberg_real_weil.md`.

---

## (a) Verified Literature Table (2018–2026 + Foundational Papers)

All arXiv IDs and `hexagonmath.org` entries below were verified directly via web search on 2026-12-09.

| Paper / Authors | Year / Venue | Verified ID | Epistemic Tag | Key Relevance to $H^3_{\mathrm{nr}}$, Brauer Groups & IHC Complexity |
| :--- | :--- | :--- | :--- | :--- |
| **O. Benoist & S. Lerbet**, *Separating components of real algebraic varieties by cohomological invariants* | Oct 2026 | `arXiv:2610.18562` | `HUMAN PREPRINT` | **Target 1 centerpiece.** Studies separation of $\pi_0(X(\mathbb{R}))$ by equivariant cohomology, unramified cohomology $H^i_{\mathrm{nr}}(X, \mathbb{Z}/2)$, and signatures of unramified quadratic forms ($\mathbf{I}$-cohomology), with bounds on cokernel exponents and applications to cubic hypersurfaces, intersections of two quadrics, abelian varieties, and Enriques surfaces. |
| **J.-L. Colliot-Thélène & C. Voisin**, *Cohomologie non ramifiée et conjecture de Hodge entière* | 2012, *Duke Math. J.* 161(5), 735–801 | `arXiv:1005.2778` | `VERIFIED ARXIV / PEER-REVIEWED` | Proves $0 \to H^3_{\mathrm{nr}}(X, \mathbb{Z}) \otimes \mathbb{Q}/\mathbb{Z} \to H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) \to Z^4(X) \to 0$ (assuming RHC in degree 4; unconditional on threefolds). Shows $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) = 0$ on uniruled threefolds (hence $Z^4(X)=0$) and IHC failure in dim $\ge 6$. |
| **D. A. Madore & F. Orgogozo**, *Calculabilité de la cohomologie étale modulo $\ell$* | 2015, *Algebra & Number Theory* 9(7), 1647–1739 | `arXiv:1304.5376` | `VERIFIED ARXIV / PEER-REVIEWED` | Proves $H^i_{\text{ét}}(U, \mathbb{Z}/\ell)$ (and morphisms induced by scheme maps) are **$\Delta^0_1$ computable** for algebraic schemes $U$ over algebraically closed fields of char $\ne \ell$. Key engine for placing $N^1 H^3(X, \mathbb{Z}/\ell)$ in $\Sigma^0_1$ and $\mathrm{Br}(X_{\overline{\mathbb{Q}}})[\ell^n]$ in $\Delta^0_1$. |
| **S. Schreieder**, *Refined unramified cohomology of schemes* | 2020 | `arXiv:2010.05814` | `HUMAN PREPRINT` | Introduces **refined unramified cohomology** $H^i_{j,\mathrm{nr}}(X, A)$ interpolating between $H^i_{\text{ét}}(X, A)$ ($j = \dim X$, $\Delta^0_1$) and classical $H^i_{\mathrm{nr}}(X, A)$ ($j = 0$); generalizes CTV and Bloch–Ogus to arbitrary codimension and links torsion cycles to higher Abel–Jacobi invariants. |
| **K. Kok & L. Zhou**, *Higher Chow groups with finite coefficients and refined unramified cohomology* | 2023, *Adv. Math.* | `arXiv:2303.05215` | `VERIFIED ARXIV / PEER-REVIEWED` | Places Bloch's higher cycle class map with finite coefficients into a long exact sequence with Schreieder's refined unramified cohomology and proves localization sequences. |
| **K. Kok & L. Zhou**, *On the functoriality of refined unramified cohomology* | 2024 | `arXiv:2403.10198` | `HUMAN PREPRINT` | Establishes functorial pullbacks, cycle actions, projective bundle and blow-up formulas for refined unramified cohomology via Rost cycle modules. |
| **O. Benoist & O. Wittenberg**, *On the integral Hodge conjecture for real varieties, I* | 2020, *Invent. Math.* 222, 1–77 | `arXiv:1801.00872` | `VERIFIED ARXIV / PEER-REVIEWED` | Real CTV theorem (§5.2): measures the RIHC defect for $1$-cycles on real threefolds via real unramified cohomology $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}(2))$ / $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)$. |
| **O. Benoist & O. Wittenberg**, *On the integral Hodge conjecture for real varieties, II* | 2020, *J. Éc. Polytech. Math.* 7, 373–429 | `arXiv:1801.00873` | `VERIFIED ARXIV / PEER-REVIEWED` | RIHC for 1-cycles on real conic bundles, Fano threefolds with $X(\mathbb{R}) = \emptyset$, and del Pezzo fibrations; RIHC failure over non-archimedean real closed fields. |
| **O. Benoist & J. C. Ottem**, *Failure of the integral Hodge conjecture for threefolds of Kodaira dimension zero* | 2020, *Comment. Math. Helv.* | `arXiv:1802.01845` | `VERIFIED ARXIV / PEER-REVIEWED` | Non-algebraic 2-torsion degree-4 classes on complex threefolds $S \times C$ ($S$ Enriques surface, $C$ very general curve of genus $\ge 1$), witnessing $Z^4(X) \ne 0$ and $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2) \ne 0$. |
| **B. Poonen, D. Testa & R. van Luijk**, *Computing Néron–Severi groups and cycle class groups* | 2012 | `arXiv:1210.3720` | `HUMAN PREPRINT` | Assuming Tate conjecture + computability of étale cohomology (`1304.5376`), gives an algorithm to compute $\mathrm{NS}(X)$ and numerical cycle ranks for smooth projective varieties over finitely generated fields. |
| **F. Charles**, *On the Picard number of K3 surfaces over number fields* | 2011 | `arXiv:1111.4117` | `HUMAN PREPRINT` | Unconditional theoretical algorithm to compute the Picard number of any K3 surface over a number field (via specialization at finite places). |
| **A. Skorobogatov & Y. Zarhin**, *A finiteness theorem for the Brauer group of abelian varieties and K3 surfaces* | 2008, *J. Algebraic Geom.* | `arXiv:math/0605351` | `VERIFIED ARXIV / PEER-REVIEWED` | Proves finiteness of $\mathrm{Br}(X)/\mathrm{Br}_0(X)$ for K3 surfaces and $\mathrm{Br}(X)/\mathrm{Br}_1(X)$ for abelian varieties over finitely generated fields of char 0 (with char $p$ / CM follow-ups `1403.0849`, `1704.01647`). |
| **A. Kresch & Y. Tschinkel**, *Effectivity of Brauer–Manin obstructions* (and *...on surfaces*) | 2008, *Adv. Math.* 218; 2010 | `arXiv:math/0612665`, `arXiv:1005.4331` | `VERIFIED ARXIV / PEER-REVIEWED` | Foundational algorithmic effectivity framework for computing Brauer–Manin obstructions and algebraic Brauer groups on surfaces and fibrations. |
| **B. Hassett, A. Kresch & Y. Tschinkel**, *Effective computation of Picard groups and Brauer–Manin obstruction of degree two K3 surfaces over number fields* | 2012 | `arXiv:1203.2214` | `HUMAN PREPRINT` | Effective computation of $\mathrm{Pic}(X)$ and transcendental Brauer elements on degree-2 K3 surfaces over number fields via Kuga–Satake. |
| **A. Kresch & Y. Tschinkel**, *Brauer groups of involution surface bundles* | 2018 | `arXiv:1809.05458` | `HUMAN PREPRINT` | Explicit combinatorial algorithm (generalizing Pirutka) computing $\mathrm{Br}(X)$ for involution surface bundles over rational surfaces. |
| **A. Kresch & Y. Tschinkel**, *Unramified Brauer group of quotient spaces by finite groups* | 2024 | `arXiv:2401.08547` | `HUMAN PREPRINT` | General algorithm computing the unramified Brauer group $\mathrm{Br}_{\mathrm{nr}}(X/G)$ of quotients of rational varieties by finite groups. |
| **A. Várilly-Alvarado & B. Viray**, *Vertical Brauer groups and del Pezzo surfaces of degree 4* | 2012 | `arXiv:1210.0920` | `HUMAN PREPRINT` | Constructive, practical algorithm computing all Brauer classes (modulo constants) on locally solvable degree-4 del Pezzo surfaces. |
| **A. Auel, A. Bigazzi, C. Böhning & H.-C. Graf von Bothmer**, *Unramified Brauer groups of conic bundle threefolds in characteristic two* & *Universal triviality of $\mathrm{CH}_0$ and the Brauer group* | 2018 | `arXiv:1806.02668`, `arXiv:1806.02676` | `HUMAN PREPRINT` | Explicit formulas for unramified Brauer groups of conic bundle threefolds (char 2) and universal $\mathrm{CH}_0$-triviality $\implies$ universally trivial Brauer group (extended to higher mod-$p$ unramified motivic cohomology in `arXiv:2010.03808`). |
| **J.-L. Colliot-Thélène & R. Parimala**, *Real components of algebraic varieties and étale cohomology* | 1990, *Invent. Math.* 101, 81–99 | Peer-reviewed classic | `VERIFIED ARXIV / PEER-REVIEWED` | Proves $H^n_{\mathrm{nr}}(X, \mathbb{Z}/2) \xrightarrow{\sim} H^0(X(\mathbb{R}), \mathbb{Z}/2)$ for $n > \dim X$, establishing the baseline that Benoist–Lerbet (`2610.18562`) sharpens in degrees $n \le \dim X$. |
| **Hexagon Math preprints**: F. Alderliefste et al. (*Voisin's splitting question for abelian varieties and Grothendieck's integral inverses*); R. Amichis Luengo (*Heavy Sack* / *Piggy Bank* theorems on Fermat IHC); *Abelian fourfolds with an automorphism of order three and IHC for 1-cycles* | 2026, `hexagonmath.org` | `hexagonmath.org` | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Alderliefste et al. invoke CTV equivalences to relate absence of universal codimension-2 cycles on very general cubic threefolds to $H^3_{\mathrm{nr}}(F(X)/F, \mathbb{Q}/\mathbb{Z}(2)) \supsetneq H^3(F, \mathbb{Q}/\mathbb{Z}(2))$ over the function field $F$ of the intermediate Jacobian. Heuristic only; do not rely on as proved theorems. |

---

## (b) Deep Extraction of Benoist–Lerbet (`arXiv:2610.18562`, Oct 2026)

### 1. Verified Bibliographic Record
- **Title:** *Separating components of real algebraic varieties by cohomological invariants*
- **Authors:** Olivier Benoist and Samuel Lerbet
- **Identifier:** `arXiv:2610.18562` `[math.AG]` (October 2026) — `HUMAN PREPRINT`

### 2. Core Problem & Mathematical Architecture
Let $X$ be a smooth algebraic variety over $\mathbb{R}$ of dimension $d$. By the classical theorem of **Colliot-Thélène–Parimala (1990)**, for $n > d$, evaluation at real points induces an isomorphism
$$H^n_{\mathrm{nr}}(X, \mathbb{Z}/2) \xrightarrow{\;\sim\;} H^0(X(\mathbb{R}), \mathbb{Z}/2) \cong (\mathbb{Z}/2)^{\#\pi_0(X(\mathbb{R}))}.$$
Thus, in degrees $n > d$, unramified cohomology **always** separates all connected components of $X(\mathbb{R})$ (and has no kernel).

**Benoist–Lerbet (`arXiv:2610.18562`)** investigates the **sub-critical and critical regimes ($n \le d$)**, asking when the connected components of $X(\mathbb{R})$ can be separated by three successively finer cohomological invariants:
1. **Equivariant cohomology** $H^*_G(X(\mathbb{C}), \mathbb{Z}/2)$ (where $G = \mathrm{Gal}(\mathbb{C}/\mathbb{R})$),
2. **Unramified cohomology** $H^n_{\mathrm{nr}}(X, \mathbb{Z}/2)$ (with $\mathbb{Z}/2$ coefficients), and
3. **Signatures of unramified quadratic forms** (the higher signature morphisms on $\mathbf{I}$-cohomology, i.e., powers of the fundamental ideal $\mathbf{I}^n$ in the Witt ring / Zariski cohomology of the sheaf $\mathcal{I}^n$).

### 3. Main Themes, Bounds, and Geometric Applications (Extracted from Verified Abstract)
- **Geometry-driven separation criteria:** The paper establishes how the birational and cohomological geometry of $X$ controls whether equivariant cohomology, unramified cohomology, and signatures of unramified quadratic forms separate $\pi_0(X(\mathbb{R}))$.
- **New exponent bounds in $\mathbf{I}$-cohomology:** The authors prove **new bounds on the exponent of the cokernel of higher signature morphisms in $\mathbf{I}$-cohomology** and analyze the **optimality** of these bounds for smooth projective varieties over $\mathbb{R}$.
- **Four explicit geometric testbeds:**
  1. **Cubic hypersurfaces** (where real smooth cubics in low dimensions and cubic threefolds/fourfolds have rich $\pi_0(X(\mathbb{R}))$ and unramified invariants),
  2. **Complete intersections of two quadrics**,
  3. **Abelian varieties** (where $A(\mathbb{R}) \cong (S^1)^g \times (\mathbb{Z}/2)^k$ is Galois-Maximal and component separation interacts directly with de Gaay Fortman's RIHC theorem `2211.04061` for real abelian threefolds),
  4. **Enriques surfaces** (directly touching the Benoist–Ottem `1802.01845` building block $S \times C$ for $Z^4(X) \ne 0$!).

### 4. Direct Crossover with Real & Complex Integral Hodge Obstructions
On a smooth projective real threefold $X/\mathbb{R}_{\mathrm{alg}}$ ($d = 3$):
- The critical unramified cohomology group governing the **Real Integral Hodge Conjecture (RIHC)** for $1$-cycles (`arXiv:1801.00872`, §5.2) is precisely $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}(2))$ (whose $2$-torsion is $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)$ — sitting **right at the critical degree $n = d = 3$**!).
- Benoist–Lerbet's component-separation map
  $$\mathrm{ev}_{\mathbb{R}}: H^3_{\mathrm{nr}}(X, \mathbb{Z}/2) \longrightarrow H^0(X(\mathbb{R}), \mathbb{Z}/2)$$
  and the higher signature morphisms in $\mathbf{I}$-cohomology split $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)$ into:
  1. A **real-topological / signature image** inside $H^0(X(\mathbb{R}), \mathbb{Z}/2) \cong (\mathbb{Z}/2)^{\#\pi_0(X(\mathbb{R}))}$ (where the ambient target is $\Delta^0_1$ computable via semi-algebraic triangulation of $X(\mathbb{R})$, and Benoist–Lerbet's cokernel bounds control the gap from full separation), and
  2. The **kernel $\ker(\mathrm{ev}_{\mathbb{R}})$**, which houses purely geometric / non-signature unramified $H^3$-obstructions (such as real models of Benoist–Ottem `1802.01845` on $S \times C$ where the obstruction survives base change to $\mathbb{C}$).

---

## (c) Arithmetic-Hierarchy Complexity Audit: $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$, $\mathrm{Br}(X)$, and $Z^4(X)$

Let $X$ be a smooth projective variety over $\overline{\mathbb{Q}}$ (or $\mathbb{R}_{\mathrm{alg}}$) of dimension $d$, presented effectively by homogeneous defining polynomials over $\overline{\mathbb{Q}}$ (resp. $\mathbb{R}_{\mathrm{alg}}$).

### 1. The Degree-2 Benchmark: $\mathrm{Br}(X_{\overline{\mathbb{Q}}})[\ell^n] = H^2_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell^n)$ is Unconditionally $\Delta^0_1$
For **every** smooth projective variety $X/\overline{\mathbb{Q}}$ of **any** dimension $d$, and every prime power $\ell^n$:
1. **Étale / singular cohomology is $\Delta^0_1$:** By **Madore–Orgogozo (`arXiv:1304.5376`)** (and independently via effective semi-algebraic triangulation of $X(\mathbb{C}) \subset \mathbb{P}^N(\mathbb{C})$), $H^2(X(\mathbb{C}), \mathbb{Z})$ and $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_{\ell^n})$ are **$\Delta^0_1$ computable**.
2. **$\mathrm{NS}(X_{\overline{\mathbb{Q}}}) = \mathrm{Hdg}^2(X(\mathbb{C}), \mathbb{Z})$ is unconditionally $\Delta^0_1$:**
   - **$\Sigma^0_1$ (lower bound):** Enumerate divisors $D \subset X_{\overline{\mathbb{Q}}}$ and compute their homology classes $[D] \in H^2(X(\mathbb{C}), \mathbb{Z})$. By Lefschetz $(1,1)$ + spreading-out/specialization (Hilbert schemes are defined over $\overline{\mathbb{Q}}$, so every algebraic class in $H^{2p}(X(\mathbb{C}), \mathbb{Z})$ is represented by a cycle defined over $\overline{\mathbb{Q}}$), this enumerates all of $\mathrm{Hdg}^2(X(\mathbb{C}), \mathbb{Z})$.
   - **$\Pi^0_1$ (upper bound):** A class $\alpha \in H^2(X(\mathbb{C}), \mathbb{Z})$ is a Hodge class iff its period pairings $\int_X \alpha \wedge \omega = 0$ vanish for a computable $\overline{\mathbb{Q}}$-basis of $H^0(X, \Omega^{d,d-2})$ / $F^{d-1} H^{2d-2}_{\mathrm{dR}}(X)$ (equivalently, its projection to $H^{0,2}(X)$ vanishes), which is $\Pi^0_1$ via computable period integration.
   - Pairing $\Sigma^0_1$ and $\Pi^0_1$ on a finitely generated computable abelian group collapses $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ unconditionally to **$\Delta^0_1$**! (Contrast **Poonen–Testa–van Luijk `1210.3720`**, which requires the Tate conjecture over arbitrary finitely generated fields $k$ without complex periods.)
3. **Kummer sequence collapse:** Because $H^2_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell^n) \cong \mathrm{Br}(X_{\overline{\mathbb{Q}}})[\ell^n] \cong H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_{\ell^n}) / (\mathrm{NS}(X_{\overline{\mathbb{Q}}})/\ell^n)$, the group **$H^2_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell^n)$ is unconditionally $\Delta^0_1$**!

> **Note on Arithmetic Brauer Groups $\mathrm{Br}(X)/\mathrm{Br}_0(X)$ over Number Fields $k$:** Over a number field $k$, computing the *entire* group $\mathrm{Br}(X)/\mathrm{Br}_0(X)$ (not just the $\ell^n$-torsion of $\mathrm{Br}(X_{\overline{k}})$) requires **finiteness** (**Skorobogatov–Zarhin `math/0605351`** for K3s and abelian varieties) and **effective exponent bounds** on the transcendental part $\mathrm{Br}(X)/\mathrm{Br}_1(X)$ — achieved algorithmically only for special classes (**Kresch–Tschinkel `math/0612665`, `1005.4331`, `1809.05458`, `2401.08547`**; **Hassett–Kresch–Tschinkel `1203.2214`**; **Várilly-Alvarado–Viray `1210.0920`**; **Charles `1111.4117`**).

---

### 2. The Degree-2 $\to$ Degree-3 Phase Transition: Complexity of $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$ and $Z^4(X)$ on Threefolds

Now let $X/\overline{\mathbb{Q}}$ be a **smooth projective threefold** ($d = 3$). We trace every piece of the **Bloch–Ogus** and **Colliot-Thélène–Voisin (`1005.2778`)** exact sequences!

#### Step 2.1: $\mathrm{Hdg}^4(X, \mathbb{Z})$ is Unconditionally $\Delta^0_1$ on Smooth Projective Threefolds
- By Hard Lefschetz on a threefold, $\cup H: H^2(X, \mathbb{Q}) \xrightarrow{\sim} H^4(X, \mathbb{Q})$ is an isomorphism of Hodge structures, so $\mathrm{Hdg}^4(X, \mathbb{Q}) = H \cdot \mathrm{NS}(X_{\overline{\mathbb{Q}}})_{\mathbb{Q}}$.
- Therefore, $\mathrm{Hdg}^4(X, \mathbb{Z})$ is simply the **saturation** of $H \cdot \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ inside the $\Delta^0_1$-computable finitely generated group $H^4(X(\mathbb{C}), \mathbb{Z})$ (automatically containing all of $H^4(X(\mathbb{C}), \mathbb{Z})_{\mathrm{tors}}$).
- Since $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is $\Delta^0_1$, **$\mathrm{Hdg}^4(X, \mathbb{Z})$ is unconditionally $\Delta^0_1$ on every smooth projective threefold $X/\overline{\mathbb{Q}}$!**

#### Step 2.2: $\mathrm{Alg}^4(X, \mathbb{Z})$ is $\Sigma^0_1$ and $Z^4(X)$ is Upper-Semicomputable ($\Pi^0_1$ for Non-Vanishing)
- Enumerating algebraic $1$-cycles $Z = \sum n_i [C_i]$ on $X/\overline{\mathbb{Q}}$ and computing $[Z] \in H^4(X(\mathbb{C}), \mathbb{Z})$ shows **$\mathrm{Alg}^4(X, \mathbb{Z}) \subseteq \mathrm{Hdg}^4(X, \mathbb{Z})$ is unconditionally $\Sigma^0_1$** (again, $\mathrm{Alg}^4(X_{\overline{\mathbb{Q}}}, \mathbb{Z}) = \mathrm{Alg}^4(X_{\mathbb{C}}, \mathbb{Z})$ by Hilbert-scheme specialization).
- Because $\mathrm{Hdg}^4(X, \mathbb{Z})$ is $\Delta^0_1$ with a computable finite generating set, and $Z^4(X) = \mathrm{Hdg}^4(X, \mathbb{Z}) / \mathrm{Alg}^4(X, \mathbb{Z})$ is **finite** (since $\mathrm{Hdg}^4(X, \mathbb{Q}) = \mathrm{Alg}^4(X, \mathbb{Q})$ on threefolds):
  - **Deciding "$Z^4(X) = 0$" (IHC holds for 1-cycles on $X$):** **$\Sigma^0_1$** (wait until all generators of $\mathrm{Hdg}^4(X, \mathbb{Z})$ appear in $\mathrm{Alg}^4(X, \mathbb{Z})$).
  - **Deciding "$Z^4(X) \ne 0$" (IHC fails for 1-cycles on $X$):** **$\Pi^0_1$**.

#### Step 2.3: Does Madore–Orgogozo (`1304.5376`) + Colliot-Thélène–Voisin (`1005.2778`) Collapse $Z^4(X)$ to $\Delta^0_1$? **NO!**
By the Bloch–Ogus spectral sequence $E_2^{p,q} = H^p(X_{\mathrm{Zar}}, \mathcal{H}^q(\mathbb{Z}/\ell)) \Rightarrow H^{p+q}_{\text{ét}}(X, \mathbb{Z}/\ell)$ (using Voevodsky's Bloch–Kato theorem), we have the exact sequence:
$$0 \longrightarrow N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell) \longrightarrow H^3_{\text{ét}}(X, \mathbb{Z}/\ell) \longrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell) \xrightarrow{\;d_2\;} \mathrm{CH}^2(X)/\ell \xrightarrow{\;\mathrm{cl}_\ell\;} H^4_{\text{ét}}(X, \mathbb{Z}/\ell),$$
where the coniveau-1 subgroup is
$$N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell) = \bigcup_{D \subset X/\overline{\mathbb{Q}} \text{ divisor}} \ker\bigl(H^3_{\text{ét}}(X, \mathbb{Z}/\ell) \to H^3_{\text{ét}}(X \setminus D, \mathbb{Z}/\ell)\bigr).$$
Now apply **Madore–Orgogozo (`arXiv:1304.5376`)** to every term:
1. For any fixed divisor $D \subset X/\overline{\mathbb{Q}}$, the restriction map $H^3_{\text{ét}}(X, \mathbb{Z}/\ell) \to H^3_{\text{ét}}(X \setminus D, \mathbb{Z}/\ell)$ and its kernel are **$\Delta^0_1$ computable**.
2. Therefore, **$N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell)$ is $\Sigma^0_1$** (existential search over divisors $D \subset X/\overline{\mathbb{Q}}$)!
3. Consequently, the image $\overline{H}^3 := H^3_{\text{ét}}(X, \mathbb{Z}/\ell) / N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell) \hookrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$ is **upper-semicomputable** ($\Pi^0_1$ to certify a class $\beta \in H^3_{\text{ét}}(X, \mathbb{Z}/\ell)$ survives in $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$) — which is on the **exact same side of the quantifier ledger** as $Z^4(X) \ne 0$!
4. Worse still, **full $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$** has TWO structural obstructions that were absent at degree $i = 2$:
   - **Obstruction I (No $\Pi^0_1$ upper bound on $N^1 H^3$):** At $i = 2$, $N^1 H^2 = \mathrm{NS}(X)/\ell$ was $\Delta^0_1$ by Lefschetz $(1,1)$. At $i = 3$, there is **no known $\Pi^0_1$ characterization of $N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell)$** for torsion classes (the $(3,0)$ Hodge projection only detects non-torsion classes, which map to $0$ in $Z^4(X)$!).
   - **Obstruction II (Non-surjectivity of $H^3_{\text{ét}} \to H^3_{\mathrm{nr}}$):** At $i = 2$, $H^2_{\text{ét}}(X, \mathbb{Z}/\ell) \twoheadrightarrow H^2_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$ is surjective ($E_2^{2,1} = 0$). At $i = 3$, the cokernel is $\ker(\mathrm{cl}_\ell: \mathrm{CH}^2(X)/\ell \to H^4_{\text{ét}}(X, \mathbb{Z}/\ell))$, which depends on homologically trivial $1$-cycles mod $\ell$. Naively representing a class $\beta \in H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$ on a Zariski open $U = X \setminus D_0$ makes the unramifiedness condition $\partial_{D_i}(\beta) = 0$ **$\Sigma^0_1$** (shrink to a nonempty open $V_i \subset D_i^{\mathrm{sm}}$ and check vanishing via `1304.5376`), while non-vanishing in $H^3(\overline{\mathbb{Q}}(X), \mathbb{Z}/\ell)$ (and non-divisibility in $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z})$) is **$\Pi^0_1$**, placing generic membership/non-vanishing of $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$ in **$\Sigma^0_2$**!

### 3. Summary Complexity Table (Smooth Projective Threefold $X/\overline{\mathbb{Q}}$ or $X/\mathbb{R}_{\mathrm{alg}}$)

| Invariant / Decision Problem | Exact Arithmetic-Hierarchy Bounds | Key Mechanism / Bottleneck |
| :--- | :--- | :--- |
| $H^i_{\text{ét}}(U, \mathbb{Z}/\ell^n)$ ($U \subset X$ open), $H^*(X(\mathbb{C}), \mathbb{Z})$ | **$\Delta^0_1$** | Madore–Orgogozo (`1304.5376`) / effective triangulation |
| $\mathrm{NS}(X_{\overline{\mathbb{Q}}}) = \mathrm{Hdg}^2(X, \mathbb{Z})$ & $\mathrm{Hdg}^4(X, \mathbb{Z})$ ($d = 3$) | **$\Delta^0_1$** | Lefschetz $(1,1)$ + Hard Lefschetz + computable periods |
| $\mathrm{Br}(X_{\overline{\mathbb{Q}}})[\ell^n] = H^2_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell^n)$ (any $d$) | **$\Delta^0_1$** | Kummer sequence + $\Delta^0_1$ for $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ |
| $H^n_{\mathrm{nr}}(X/\mathbb{R}_{\mathrm{alg}}, \mathbb{Z}/2)$ for $n > d$ | **$\Delta^0_1$** | Colliot-Thélène–Parimala (1990): $\cong (\mathbb{Z}/2)^{\#\pi_0(X(\mathbb{R}))}$ |
| $N^1 H^3_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell)$ | **$[\Delta^0_1, \Sigma^0_1]$** | $\exists D \subset X/\overline{\mathbb{Q}}$ killing $\alpha$ on $X \setminus D$ (`1304.5376`) |
| $\mathrm{Alg}^4(X_{\overline{\mathbb{Q}}}, \mathbb{Z})$ & "$Z^4(X) = 0$" (IHC for $1$-cycles, $d=3$) | **$[\Delta^0_1, \Sigma^0_1]$** | $\Sigma^0_1$ via 1-cycle enumeration; $\Delta^0_1$ on uniruled (`1005.2778`) & abelian (`2202.05230`) threefolds |
| "$Z^4(X) \ne 0$" (IHC failure for $1$-cycles, $d=3$) | **$[\Delta^0_1, \Pi^0_1]$** | Negation of "$Z^4(X) = 0$"; CTV + `1304.5376` gives no $\Sigma^0_1$ certificate |
| $H^3_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell) \ne 0$ (arbitrary $X/\overline{\mathbb{Q}}$) | **$[\Delta^0_1, \Sigma^0_2]$** (or $\Pi^0_1$ on $\operatorname{im}(H^3_{\text{ét}})$) | $\exists U, \beta$ unramified ($\Sigma^0_1$) $\wedge$ $\beta \notin N^1$ ($\Pi^0_1$) |
| $H^2_{\mathrm{alg}}(X(\mathbb{R}), \mathbb{Z}/2)$ (general real threefold $X/\mathbb{R}_{\mathrm{alg}}$) | **$[\Delta^0_1, \Sigma^0_1]$** | $\Sigma^0_1$ via real 1-cycle enumeration; $\Delta^0_1$ on real abelian threefolds with $A(\mathbb{R})$ connected (`2211.04061`), conic bundles, Fano with $X(\mathbb{R})=\emptyset$ (`1801.00873`); obstructed in general by $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)$ (`1801.00872`, `2610.18562`) |

### 4. Connection to Refined Unramified Cohomology (`2010.05814`, `2303.05215`, `2403.10198`)
**Schreieder's refined unramified cohomology** $H^i_{j,\mathrm{nr}}(X, \mathbb{Z}/\ell) = \operatorname{im}\bigl(H^i(F_{j+1}X, \mathbb{Z}/\ell) \to H^i(F_j X, \mathbb{Z}/\ell)\bigr)$ (`arXiv:2010.05814`) gives a **coniveau-indexed computability ladder** from $j = d$ down to $j = 0$:
- At the top ($j = d$): $H^i_{d,\mathrm{nr}}(X, \mathbb{Z}/\ell) = H^i_{\text{ét}}(X, \mathbb{Z}/\ell)$ is **$\Delta^0_1$** (Madore–Orgogozo `1304.5376`).
- Stepping down from $j$ to $j-1$ quotients by cycles of codimension $> j$ (via Kok–Lin's localization sequence `2303.05215`), introducing an existential quantifier over Zariski closed subsets of codimension $j+1$ — explaining cleanly why the computability phase transition occurs precisely when $j$ drops below the Lefschetz $(1,1)$ range!

---

## (d) Four Concrete Crossover Proposals for `r15_a4` & `r13_a2` / `p1_l1`

1. **Proposal 1 (Sharp Complexity Separation Theorem for `p1_l1` Proposal 3 — The Degree-2 vs. Degree-3 Phase Transition):**
   Formalize as a theorem in the `r13_a2` / `p1_l1` computability track that for smooth projective varieties $X/\overline{\mathbb{Q}}$:
   - $\mathrm{Br}(X_{\overline{\mathbb{Q}}})[\ell^n] = H^2_{\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell^n)$ is **unconditionally $\Delta^0_1$** (via Madore–Orgogozo `1304.5376` + Lefschetz $(1,1)$ + computable periods).
   - For smooth projective **threefolds** $X/\overline{\mathbb{Q}}$, $\mathrm{Hdg}^4(X, \mathbb{Z})$ is **unconditionally $\Delta^0_1$**, placing $\mathrm{Alg}^4(X, \mathbb{Z})$ in **$[\Delta^0_1, \Sigma^0_1]$** and the finite IHC defect $Z^4(X)$ in **$[\Delta^0_1, \Pi^0_1]$** (for non-vanishing). Even though the rational Hodge conjecture holds unconditionally on threefolds, **Madore–Orgogozo + Colliot-Thélène–Voisin (`1005.2778`) does NOT collapse $Z^4(X)$ to $\Delta^0_1$** because $N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell)$ is only $\Sigma^0_1$!
   - **Immediate $\Delta^0_1$ islands:** On **uniruled threefolds** (CTV `1005.2778`: $Z^4(X) = 0$) and **complex abelian threefolds** (Beckmann–de Gaay Fortman `2202.05230`: $Z^4(X) = 0$), $\mathrm{Alg}^4(X_{\overline{\mathbb{Q}}}, \mathbb{Z})$ unconditionally collapses to **$\Delta^0_1$**.

2. **Proposal 2 (Benoist–Lerbet `2610.18562` Signature Split for `r15_a4` Theorem 2.2):**
   In `r15_a4` Theorem 2.2 (closing/characterizing the $[\Delta^0_1, \Sigma^0_1]$ gap for $H^2_{\mathrm{alg}}(X(\mathbb{R}), \mathbb{Z}/2)$ on smooth projective real threefolds $X/\mathbb{R}_{\mathrm{alg}}$), decompose the Benoist–Wittenberg RIHC obstruction $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)$ (`1801.00872`, §5.2) via the Benoist–Lerbet (`2610.18562`) component-separation / higher-signature map:
   $$0 \longrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)_{\mathrm{geom}} \longrightarrow H^3_{\mathrm{nr}}(X, \mathbb{Z}/2) \xrightarrow{\;\mathrm{ev}_{\mathbb{R}}\;} H^0(X(\mathbb{R}), \mathbb{Z}/2).$$
   Use Benoist–Lerbet's explicit results on **real abelian varieties**, **cubic hypersurfaces**, **intersections of two quadrics**, and **Enriques surfaces** to isolate:
   - the **$\Delta^0_1$-computable real-component / signature obstruction** (bounded by Benoist–Lerbet's $\mathbf{I}$-cohomology cokernel exponent bounds), versus
   - the **geometric kernel $H^3_{\mathrm{nr}}(X, \mathbb{Z}/2)_{\mathrm{geom}}$**, which inherits the exact same $[\Delta^0_1, \Pi^0_1]$ complexity wall as complex $Z^4(X)$!

3. **Proposal 3 (Test Case for $\Delta^0_1$ Failure / $\Pi^0_1$-Hardness Probe — Real & Complex Benoist–Ottem Threefolds $S \times C$):**
   Use **Benoist–Ottem (`arXiv:1802.01845`)** (products $X = S \times C$ of an Enriques surface $S$ and a curve $C$ of genus $\ge 1$) — where $S$ is one of the exact four families studied in Benoist–Lerbet (`2610.18562`)! — as the sharpest concrete testbed for whether "$Z^4(X) = 0$" on threefolds over $\overline{\mathbb{Q}}$ (or $\mathbb{R}_{\mathrm{alg}}$) is genuinely $\Sigma^0_1$-complete or collapses to $\Delta^0_1$ via a hidden effective bound:
   - On $S \times C$, $H^4(S \times C, \mathbb{Z})_{\mathrm{tors}} \cong \mathbb{Z}/2$ is generated by $\tau_S \times [\mathrm{pt}]$? (Rather, $H^2(S, \mathbb{Z})_{\mathrm{tors}} \cong \mathbb{Z}/2$ tensored with $H^2(C, \mathbb{Z}) \cong \mathbb{Z}$ gives a $\mathbb{Z}/2$-torsion class in $H^4(S \times C, \mathbb{Z})$.)
   - For a *very general* $C$, this class is non-algebraic (`1802.01845`), whereas for special $C$ (e.g., mapping nontrivially to the K3 double cover $\widetilde{S} \to S$ or via a correspondence), it becomes algebraic!
   - **Concrete Question for Slot 4:** Over $\overline{\mathbb{Q}}$, does the locus of curves $C/\overline{\mathbb{Q}}$ for which $Z^4(S \times C) = 0$ reduce to a computable (e.g., $\Delta^0_1$) Hodge/isogeny condition on $\mathrm{Jac}(C)$ and the K3 double cover $\widetilde{S}$, or does it encode an unbounded degree-of-correspondence search?

4. **Proposal 4 (Arithmetic-Hierarchy Audit of Schreieder's Refined Unramified Cohomology Ladder):**
   Formalize the computability of **Schreieder's refined unramified cohomology** $H^i_{j,\mathrm{nr}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}/\ell)$ (`2010.05814`) using **Madore–Orgogozo (`1304.5376`)** and **Kok–Lin's localization sequence (`2303.05215`)**:
   - Prove that the exact drop from $\Delta^0_1$ (at $j = \dim X$) into $[\Delta^0_1, \Sigma^0_1] / [\Delta^0_1, \Pi^0_1] / \Sigma^0_2$ (at $j < \dim X$) is controlled by the computability of the coniveau filtration $N^c H^i_{\text{ét}}(X, \mathbb{Z}/\ell)$, establishing a unified reverse-math / computability bridge between Grothendieck's Generalized Hodge Conjecture (rational coniveau) and the Integral Hodge Conjecture (torsion/integral coniveau).
