# Linking Forms of Higher Branched Covers, Brieskorn Singularity Links, and Positive-Curvature Metric Moduli: A Manin-Programme Crossover

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00897`.

> **Provenance note.** Three primary inputs are refereed-track arXiv preprints: `arXiv:2612.12781` (Wojciech Politarczyk), `arXiv:2612.12971` (Fuquan Fang, Kefeng Liu, Liangdi Zhang), and `arXiv:2612.13559` (Carlos A. Cadavid, Juan D. Vélez). One primary input, `hexagon:2612.00897` (sponsored by Yao Liu; `status: published`, `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`), is an AI-written, unaudited preprint; its claims are isolated as a named black-box hypothesis `(H-Weaving)`, and every result depending on it (Theorem 4.1(2)–(3)) is explicitly labeled **Conditional on `hexagon:2612.00897`**. All theorems in Parts I–III and Theorem 4.1(1) are unconditional modulo the cited arXiv preprints and classical results.

---

## Overview

This package crosses four recent geometric-topology and singularity-link preprints (`arXiv:2612.12781`, `arXiv:2612.12971`, `arXiv:2612.13559`, and `hexagon:2612.00897`) with three structural frontiers of the Manin programme: **finite-torsion bilinear-form decidability**, **manifold and metric-moduli classification cutoffs**, and the **$(p,q,r)$ generalized-Fermat / Brieskorn arithmetic trichotomy**.

1. **Higher Branched-Cover Linking-Form Rigidity (`arXiv:2612.12781`, Politarczyk) $\times$ Finite-Torsion Bilinear-Form Decidability:** We prove that ordinary and $\mathbb{Z}/k\mathbb{Z}$-equivariant isometry of nonsingular finite-torsion symmetric bilinear linking forms $(T, \lambda)$ are unconditionally decidable, and that Politarczyk's algebraic rigidity theorem collapses the entire infinite tower $\mathcal{L}_{\mathrm{br}}(K)$ of finite-homology cyclic branched-cover linking forms of a knot $K \subset S^3$ (with fixed Alexander module $A(K)$) to a **single decidable finite-torsion bilinear-form test at $k = 2$** — contrasting sharply with links (where rigidity fails) and with the infinite-rank blind spots of prime-power linking-form invariants inside the smooth knot concordance group $\mathcal{C}$.
2. **Positive-Curvature Metric Moduli on Homotopy Spheres (`arXiv:2612.12971`, Fang–Liu–Zhang) $\times$ Smooth-vs-Metric Classification Separation:** Even on simply connected homotopy $(4b+3)$-spheres — where $\pi_1(\Sigma) = 1$, all $\pi_1$-driven $K$-theoretic and assembly obstructions vanish identically, and smooth diffeomorphism classification is of finite type ($|\Theta_{4b+3}| < \infty$) — `arXiv:2612.12971` yields infinitely many path-connected components in $\mathcal{M}_{\mathrm{spc}}(\Sigma)$, $\mathcal{M}_{\sec > 0}(\Sigma)$, $\mathcal{M}_{\mathrm{psc}}(\Sigma)$, and $\mathcal{C}_{\ge 0}(\Sigma)$ (with full Kreck–Stolz $s$-invariant saturation in dimensions $7$ and $11$). Crossing this with `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover` (Theorem 2.2) yields a sharp four-regime manifold-classification hierarchy.
3. **First Eigenfunctions and Horizontal Heegaard Splittings of Brieskorn Homology Spheres (`arXiv:2612.13559`, Cadavid–Vélez) $\times$ The $(p,q,r)$ Generalized-Fermat Trichotomy:** Brieskorn spheres $\Sigma(p,q,r) = \{z_1^p + z_2^q + z_3^r = 0\} \cap S^5$ are the links of the same generalized-Fermat singularities whose orbifold Euler characteristic $\chi(p,q,r) = 1/p + 1/q + 1/r - 1$ governs `EffectivePellSUnitAndBlueprintManinCrossover` (Theorem 4) and `EuclideanSignaturesAndTheCMGenusOneLayer`. We prove that among pairwise coprime $2 \le p < q < r$, $(2,3,5)$ is the unique spherical triple, **no** Euclidean triple occurs (disjoint from the CM genus-one layer), and on the hyperbolic locus: (a) $\lambda_1(\Sigma(p,q,r))$ attains its **unique global maximum** $\lambda_1 = 42$ at the Hurwitz triple $(2,3,7)$ with an explicit spectral gap to $\le 66/25$ at $(2,3,11)$ and $O_{p,q}(1/r)$ decay; (b) strong irreducibility ($r > pq$) is equivalent for $g \ge 3$ to the purely spectral bound $\lambda_1 < (g-1)/(g-2)^2$; and (c) the pair $(\lambda_1, \mathrm{MorseSig}(f_1))$ **uniquely and effectively recovers** $(p,q,r)$ and the oriented diffeomorphism type of $\Sigma(p,q,r)$.
4. **Weaving Knots (`hexagon:2612.00897`, conditional) $\times$ Torus-Knot Genus Contrast and Branched-Cover Obstruction Ceilings:** Unconditionally, every weaving knot $W(p,q)$ ($p \ge 3, q \ge 2, \gcd(p,q)=1$) has Seifert genus $g(W(p,q)) = \frac{1}{2}(p-1)(q-1) = g(T(p,q)) = \frac{1}{2}g_{\mathrm{nodal}}(\Sigma(p,q,r))$. Conditionally on `(H-Weaving)`, while torus knots satisfy $g_4/g \equiv 1$, weaving knots obey a sharp parity dichotomy ($g_4/g \to 0$ for fixed odd $p$ vs. $g_4/g \to 1/(p-1)$ for fixed even $p$), imposing uniform ceilings on all concordance-genus and branched-cover obstructions for odd $p$ and yielding a rigid metabolic linking-form tower for $W(7,2)$.

---

## Summary of Results

| Result | Statement (abbreviated) | Primary Input | Status |
| :--- | :--- | :--- | :--- |
| **Theorem 1.1** | Ordinary and $\mathbb{Z}/k\mathbb{Z}$-equivariant finite-torsion linking-form equivalence are decidable; for knots with isomorphic Alexander modules, equality of the entire infinite finite-homology cyclic branched-cover linking-form tower collapses to a single decidable test at $k = 2$ (unlike links), while prime-power linking-form concordance invariants retain infinite-rank free kernels. | `arXiv:2612.12781` (Politarczyk), Wall / Kawauchi–Kojima | **Unconditional** (modulo `arXiv:2612.12781`) |
| **Theorem 2.1** | On every homotopy $7$-sphere, half of the $992$ oriented homotopy $11$-spheres, and every one-sided quaternionic homotopy $(4b+3)$-sphere ($b \ge 3$, $\ge 45\,263\,264$ smooth types in dim $23$), $\pi_1 = 1$ and $|\Theta_{4b+3}| < \infty$, yet $\mathcal{M}_{\mathrm{spc}}$, $\mathcal{M}_{\sec>0}$, $\mathcal{M}_{\mathrm{psc}}$, and $\mathcal{C}_{\ge 0}$ all have infinitely many path components (with full Kreck–Stolz $s$-invariant saturation in dims $7, 11$). | `arXiv:2612.12971` (Fang–Liu–Zhang), Kervaire–Milnor | **Unconditional** (modulo `arXiv:2612.12971`) |
| **Theorem 2.2** | Sharp four-regime manifold-classification cutoff separating finite-type smooth homotopy spheres ($\pi_1=1$), infinite-$\pi_0$ positive-curvature metric moduli ($\pi_1=1$), $\Sigma^0_1$-complete loop contractibility under Full Farrell–Jones ($\pi_1 = \Gamma_{\mathrm{Kh}}$), and Markov $\Sigma^0_1$-complete general classification. | `arXiv:2612.12971`, `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover` (Thm 2.2) | **Unconditional** (modulo cited preprints) |
| **Theorem 3.1** | Complete $(p,q,r)$ arithmetic–spectral–Heegaard trichotomy for pairwise coprime Brieskorn links: unique spherical $(2,3,5)$, empty Euclidean stratum, unique hyperbolic spectral maximum $\lambda_1(2,3,7) = 42$ with gap $\le 66/25$, exact spectral strong-irreducibility criterion $\lambda_1 < (g-1)/(g-2)^2$ ($g \ge 3$), and unique effective recovery of $(p,q,r)$ from $(\lambda_1, \mathrm{MorseSig}(f_1))$. | `arXiv:2612.13559` (Cadavid–Vélez), Neumann–Raymond | **Unconditional** (modulo `arXiv:2612.13559`) |
| **Theorem 4.1** | (1) $g(W(p,q)) = \frac{1}{2}(p-1)(q-1) = g(T(p,q)) = \frac{1}{2}g_{\mathrm{nodal}}(\Sigma(p,q,r))$ unconditionally. (2)–(3) Under `(H-Weaving)`, sharp parity dichotomy $g_4/g \to 0$ (odd $p$) vs. $1/(p-1)$ (even $p$) contrasting with $g_4(T(p,q))/g(T(p,q)) \equiv 1$, uniform obstruction ceilings for odd $p$, and metabolic tower rigidity for $W(7,2)$. | `hexagon:2612.00897`, `arXiv:2612.12781`, Crowell–Murasugi, Kronheimer–Mrowka | (1) **Unconditional**; (2)–(3) **Conditional on `hexagon:2612.00897`** |

---

## Part I: Rigidity of Higher Branched-Cover Linking Forms and Finite-Torsion Bilinear-Form Decidability

### 1.1 Cited Input (`arXiv:2612.12781`)

Let $T$ be a finite abelian group. A **(nonsingular symmetric) linking form** on $T$ is a symmetric bilinear pairing $\lambda : T \times T \to \mathbb{Q}/\mathbb{Z}$ whose adjoint $T \to \operatorname{Hom}(T, \mathbb{Q}/\mathbb{Z})$, $x \mapsto \lambda(x, -)$, is an isomorphism. If a finite cyclic group $G = \mathbb{Z}/k\mathbb{Z}$ acts on $T$ by automorphisms, $\lambda$ is **$G$-equivariant** if $\lambda(gx, gy) = \lambda(x, y)$ for all $g \in G$ and $x, y \in T$.

For a knot $K \subset S^3$ and an integer $k \ge 2$, let $\Sigma_k(K)$ denote the $k$-fold cyclic branched cover of $S^3$ branched along $K$, equipped with its canonical $\mathbb{Z}/k\mathbb{Z}$ deck-transformation action. Whenever $H_1(\Sigma_k(K); \mathbb{Z})$ is finite, Poincaré–Lefschetz duality endows $H_1(\Sigma_k(K); \mathbb{Z})$ with a nonsingular $\mathbb{Z}/k\mathbb{Z}$-equivariant linking form
$$\lambda_k : H_1(\Sigma_k(K); \mathbb{Z}) \times H_1(\Sigma_k(K); \mathbb{Z}) \longrightarrow \mathbb{Q}/\mathbb{Z}.$$

> **Cited Theorem A (Wojciech Politarczyk, `arXiv:2612.12781`).**
> 1. *(Algebraic Rigidity)* On any regular finite $\mathbb{Z}[\mathbb{Z}/m\mathbb{Z}]$-module, a nonsingular equivariant linking form is unique up to equivariant isometry whenever it exists, without any coprimality assumption between $m$ and the order of the module.
> 2. *(Higher Branched-Cover Collapse for Knots)* For any knot $K \subset S^3$, in odd covering degree $k$ — and in even degree $k$ whenever $H_1(\Sigma_k(K); \mathbb{Z})$ is finite — the equivariant linking form $\lambda_k$ of $\Sigma_k(K)$ carries no additional information beyond the underlying homological invariants (the $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-module structure on $H_1(\Sigma_k(K); \mathbb{Z})$) and the linking form $\lambda_2$ of the double branched cover $\Sigma_2(K)$. By contrast, rigidity fails for links.
> 3. *(Unknotting and Concordance Kernels)* For knots with cyclic Alexander module, higher-cover linking forms carry no more obstruction information for algebraic unknotting number one than Lickorish's double-cover condition, and the associated prime-power concordance invariants have infinite-rank free direct summands in their kernels.

### 1.2 Finite-Torsion Linking-Form Decidability and Infinite-Tower Collapse

Define the **finite-homology cyclic branched-cover linking-form tower** of a knot $K \subset S^3$ to be the indexed family
$$\mathcal{L}_{\mathrm{br}}(K) := \Big\{ \big(H_1(\Sigma_k(K); \mathbb{Z}),\; \lambda_k\big) : k \ge 2,\; |H_1(\Sigma_k(K); \mathbb{Z})| < \infty \Big\},$$
considered up to $\mathbb{Z}/k\mathbb{Z}$-equivariant isometry at each level $k$. Let $A(K) := H_1(\widetilde{X}_K; \mathbb{Z})$ denote the classical Alexander module of $K$ as a finitely generated $\mathbb{Z}[t, t^{-1}]$-module, where $\widetilde{X}_K \to S^3 \setminus \nu(K)$ is the infinite cyclic cover.

**Theorem 1.1 (Finite-Torsion Linking-Form Decidability and Higher Branched-Cover Collapse).**
*Assume Cited Theorem A (`arXiv:2612.12781`). Then:*
1. *(Unconditional Decidability of Finite-Torsion Linking-Form Equivalence)* Given two finite abelian groups $T_1, T_2$ (presented by finite integer relation matrices) equipped with nonsingular symmetric linking forms $\lambda_1, \lambda_2 : T_i \times T_i \to \mathbb{Q}/\mathbb{Z}$ (specified by rational Gram matrices modulo $\mathbb{Z}$) and finite cyclic group actions of $G = \mathbb{Z}/k\mathbb{Z}$ (specified by generator matrices on $T_i$):
   - Deciding ordinary isometry $(T_1, \lambda_1) \cong (T_2, \lambda_2)$ is **unconditionally decidable** (reducing via orthogonal primary decomposition to Wall / Kawauchi–Kojima complete invariants).
   - Deciding $G$-equivariant isometry $(T_1, \lambda_1) \cong_G (T_2, \lambda_2)$ is **unconditionally decidable**.
2. *(Exact Finite Collapse of the Infinite Knot Tower)* For any two knots $K_1, K_2 \subset S^3$ with isomorphic Alexander modules $A(K_1) \cong A(K_2)$ (as $\mathbb{Z}[t, t^{-1}]$-modules):
   - $H_1(\Sigma_k(K_1); \mathbb{Z}) \cong H_1(\Sigma_k(K_2); \mathbb{Z})$ as $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-modules for every $k \ge 2$ (and in particular, the index sets $\{k \ge 2 : |H_1(\Sigma_k(K_i))| < \infty\}$ coincide);
   - the entire infinite tower $\mathcal{L}_{\mathrm{br}}(K_1)$ is levelwise equivariantly isometric to $\mathcal{L}_{\mathrm{br}}(K_2)$ **if and only if** their double-cover linking forms are isometric:
     $$\big(H_1(\Sigma_2(K_1); \mathbb{Z}), \lambda_2^{(1)}\big) \cong \big(H_1(\Sigma_2(K_2); \mathbb{Z}), \lambda_2^{(2)}\big).$$
   Thus, modulo $A(K_1) \cong A(K_2)$, equivalence of the infinite tower $\mathcal{L}_{\mathrm{br}}(K)$ reduces to a **single decidable finite-torsion bilinear-form test** at $k = 2$.
3. *(Link Non-Rigidity and Concordance Blind Spots)* The finite collapse of (2) fails for multi-component links (where higher-cover linking forms carry strictly new information beyond homological invariants and lower covers). Moreover, for knots, the prime-power linking-form concordance invariants derived from $\mathcal{L}_{\mathrm{br}}(K)$ have infinite-rank free direct summands in their kernels inside the smooth knot concordance group $\mathcal{C}$, and for knots with cyclic Alexander module, $\mathcal{L}_{\mathrm{br}}(K)$ adds zero algebraic unknotting-number-one obstruction power beyond Lickorish's double-cover test.

*Proof.*
**(1)** Compute the Smith normal forms of the integer presentation matrices of $T_1, T_2$ to obtain explicit finite lists of elements and primary decompositions $T_i = \bigoplus_p T_{i,p}$. If $T_1 \not\cong T_2$ as abelian groups, reject. Otherwise, for ordinary isometry, primary components of distinct primes are mutually orthogonal with respect to $\lambda_i$ (since if $p^a x = 0$ and $q^b y = 0$ with $\gcd(p,q)=1$, then $\lambda_i(x,y) \in \mathbb{Q}/\mathbb{Z}$ is annihilated by both $p^a$ and $q^b$, hence equals $0$). Thus $(T_1, \lambda_1) \cong (T_2, \lambda_2)$ iff $(T_{1,p}, \lambda_{1,p}) \cong (T_{2,p}, \lambda_{2,p})$ for every prime $p \mid |T_1|$. On each $p$-primary component, the Wall (1963) / Kawauchi–Kojima (1980) classification provides a complete, finite, effectively computable invariant system: for odd $p$, the homogeneous $p^r$-block ranks and Legendre symbols of block determinants; for $p = 2$, the homogeneous $2^r$-block ranks, parity types (even vs. odd), and Gauss-sum invariants $\sigma_k \in \mathbb{Z}/8\mathbb{Z}$ (or equivalently, direct finite verification). For $G$-equivariant isometry with $G = \mathbb{Z}/k\mathbb{Z}$, since $T_1$ and $T_2$ are finite abelian groups with explicitly listed elements and generators, the set $\operatorname{Iso}_G(T_1, T_2)$ of all $G$-equivariant group isomorphisms $f : T_1 \to T_2$ is finite and effectively enumerable (bounded by $|T_2|^{d}$ where $d$ is the number of generators of $T_1$). For each $f \in \operatorname{Iso}_G(T_1, T_2)$, checking $\lambda_2(f(e_r), f(e_s)) = \lambda_1(e_r, e_s)$ in $\mathbb{Q}/\mathbb{Z}$ on all pairs of generators $(e_r, e_s)$ of $T_1$ terminates in finite time and decides $(T_1, \lambda_1) \cong_G (T_2, \lambda_2)$.

**(2)** Let $X_K = S^3 \setminus \nu(K)$ be the exterior of a knot $K \subset S^3$, $\widetilde{X}_K \to X_K$ its infinite cyclic cover with deck transformation $t$, and $X_k = \widetilde{X}_K / \langle t^k \rangle$ its $k$-fold cyclic unbranched cover. The Wang/Milnor exact sequence for the infinite cyclic cover $\widetilde{X}_K \to X_k$ (with deck group $\langle t^k \rangle \cong \mathbb{Z}$) yields
$$H_1(\widetilde{X}_K; \mathbb{Z}) \xrightarrow{\;t^k - 1\;} H_1(\widetilde{X}_K; \mathbb{Z}) \longrightarrow H_1(X_k; \mathbb{Z}) \longrightarrow H_0(\widetilde{X}_K; \mathbb{Z}) \xrightarrow{\;0\;} H_0(\widetilde{X}_K; \mathbb{Z}),$$
giving a short exact sequence of $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-modules
$$0 \longrightarrow A(K)/(t^k - 1)A(K) \longrightarrow H_1(X_k; \mathbb{Z}) \longrightarrow \mathbb{Z} \longrightarrow 0.$$
The lifted meridian $\tilde{\mu}_k \subset \partial X_k$ is fixed by the deck transformation $t$ and maps to a generator of the quotient $\mathbb{Z} \cong \pi_1(X_k)/\pi_1(\widetilde{X}_K)$. Forming the branched cover $\Sigma_k(K)$ attaches a solid torus killing $\tilde{\mu}_k$, which kills the $\mathbb{Z}$-quotient cleanly and induces a canonical $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-module isomorphism
$$H_1(\Sigma_k(K); \mathbb{Z}) \cong A(K)/(t^k - 1)A(K).$$
Hence $A(K_1) \cong A(K_2)$ implies $H_1(\Sigma_k(K_1); \mathbb{Z}) \cong H_1(\Sigma_k(K_2); \mathbb{Z})$ as $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-modules for every $k \ge 2$ (in particular, $H_1(\Sigma_2(K_i); \mathbb{Z})$ is always finite of odd order $|\Delta_{K_i}(-1)|$, and the set of $k \ge 2$ with $|H_1(\Sigma_k(K_i))| < \infty$ depends only on $A(K_i)$).

Now assume $(H_1(\Sigma_2(K_1)), \lambda_2^{(1)}) \cong (H_1(\Sigma_2(K_2)), \lambda_2^{(2)})$. Note that on $H_1(\Sigma_2(K_i))$, the deck involution $t$ acts as $-1$ (since $t + 1$ annihilates $H_1(\Sigma_2(K_i))$ because $t^2 - 1 = (t-1)(t+1)$ and $t-1$ is an automorphism of $A(K_i)$), so every ordinary isometry of $\lambda_2$ is automatically $\mathbb{Z}/2\mathbb{Z}$-equivariant. By Cited Theorem A(2) (`arXiv:2612.12781`), for every $k \ge 3$ with $|H_1(\Sigma_k(K_i))| < \infty$ (both odd and even $k$), the equivariant linking form $\lambda_k^{(i)}$ is uniquely determined up to $\mathbb{Z}/k\mathbb{Z}$-equivariant isometry by the $\mathbb{Z}[\mathbb{Z}/k\mathbb{Z}]$-module $H_1(\Sigma_k(K_i))$ and the double-cover linking form $\lambda_2^{(i)}$. Since both coincide for $K_1$ and $K_2$, we obtain $(H_1(\Sigma_k(K_1)), \lambda_k^{(1)}) \cong_{\mathbb{Z}/k\mathbb{Z}} (H_1(\Sigma_k(K_2)), \lambda_k^{(2)})$ for every $k \ge 2$ with finite $H_1$. The converse is immediate by restricting to $k = 2$. Combining this equivalence with (1) gives the reduction to a single decidable finite-torsion bilinear-form test at $k = 2$.

**(3)** Follows directly from Cited Theorem A(2)–(3) (`arXiv:2612.12781`). $\blacksquare$

---

## Part II: Positive-Curvature Metric Moduli on Homotopy Spheres and the Manifold-Classification Cutoff

### 2.1 Cited Input (`arXiv:2612.12971`)

For a closed smooth manifold $M$, let $\mathcal{R}^+(M)$ be the space of Riemannian metrics of positive scalar curvature (PSC), $\mathcal{R}_{\sec > 0}(M) \subseteq \mathcal{R}^+(M)$ the subspace of metrics of positive sectional curvature, and $\mathcal{R}_{\mathrm{spc}}(M) \subseteq \mathcal{R}_{\sec > 0}(M)$ the subspace of strongly positively curved metrics. Quotienting by the diffeomorphism group $\mathrm{Diff}(M)$ (acting by pullback) yields the corresponding moduli spaces
$$\mathcal{M}_{\mathrm{spc}}(M) \longrightarrow \mathcal{M}_{\sec > 0}(M) \longrightarrow \mathcal{M}_{\mathrm{psc}}(M),$$
and taking conformal classes yields the moduli space $\mathcal{C}_{\ge 0}(M)$ of conformal classes with nonnegative Yamabe constant.

> **Cited Theorem B (Fuquan Fang, Kefeng Liu, Liangdi Zhang, `arXiv:2612.12971`).**
> *Every homotopy $7$-sphere, half of the $992$ oriented homotopy $11$-spheres (i.e., $496$ oriented smooth types), and every one-sided quaternionic homotopy sphere in dimension $4b+3$ ($b \ge 3$; covering at least $45\,263\,264$ oriented smooth types in dimension $23$) admit strongly positively curved metrics lying in infinitely many path-connected components of $\mathcal{M}_{\mathrm{psc}}(\Sigma)$. Their conformal classes lie in infinitely many noncompact components of $\mathcal{C}_{\ge 0}(\Sigma)$. On each of these $7$- and $11$-dimensional homotopy spheres, the Kreck–Stolz $s$-invariant takes the exact same range on these strongly positively curved metrics as on all positive scalar curvature metrics.*

### 2.2 Smooth-vs-Metric Separation and the Four-Regime Cutoff

**Theorem 2.1 (Smooth-Structure vs. Metric-Moduli Separation on Simply Connected Homotopy Spheres).**
*Assume Cited Theorem B (`arXiv:2612.12971`). Let $\Sigma$ be any smooth homotopy $(4b+3)$-sphere in the Fang–Liu–Zhang family (all $28$ oriented homotopy $7$-spheres, $496$ of the $992$ oriented homotopy $11$-spheres, or any one-sided quaternionic homotopy sphere in dimension $4b+3$, $b \ge 3$, including at least $45\,263\,264$ oriented smooth types in dimension $23$). Then:*
1. *(Finite-Type Smooth Classification and Vanishing $\pi_1$-Obstructions)* $\pi_1(\Sigma) = 1$, all $\pi_1$-driven $K$-theoretic and assembly obstructions (Whitehead torsion $\mathrm{Wh}(\{1\}) = 0$, Novikov, Farrell–Jones, Baum–Connes, and the Stable Gromov–Lawson–Rosenberg conjecture) vanish identically, and the Kervaire–Milnor group $\Theta_{4b+3}$ of oriented smooth homotopy $(4b+3)$-spheres is **finite**.
2. *(Infinite-Component Geometric and Conformal Moduli Explosion)* Nevertheless, all four moduli spaces $\mathcal{M}_{\mathrm{spc}}(\Sigma)$, $\mathcal{M}_{\sec > 0}(\Sigma)$, $\mathcal{M}_{\mathrm{psc}}(\Sigma)$, and $\mathcal{C}_{\ge 0}(\Sigma)$ have **infinitely many path-connected components** (and $\mathcal{C}_{\ge 0}(\Sigma)$ has infinitely many noncompact components).
3. *(Full $s$-Invariant Saturation in Dimensions $7$ and $11$)* For each such $7$- and $11$-dimensional homotopy sphere $\Sigma$, the natural inclusion $\mathcal{M}_{\mathrm{spc}}(\Sigma) \hookrightarrow \mathcal{M}_{\mathrm{psc}}(\Sigma)$ induces a **surjection** onto the Kreck–Stolz $s$-invariant image $s(\mathcal{M}_{\mathrm{psc}}(\Sigma)) \subset \mathbb{Q}/\mathbb{Z}$. In particular, strengthening scalar curvature positivity to strong positive curvature produces zero collapse in the $s$-invariant range.

*Proof.*
**(1)** By definition, a homotopy $(4b+3)$-sphere $\Sigma$ is homotopy equivalent to $S^{4b+3}$, so $\pi_1(\Sigma) = 1$ (since $4b+3 \ge 7 > 1$). For the trivial group $\Gamma = \{1\}$, the assembly maps in $K$- and $L$-theory are identity maps, $\mathrm{Wh}(\{1\}) = 0$, and the Kervaire–Milnor theorem (1963) establishes that $\Theta_n$ is finite for every $n \ge 5$ (specifically $|\Theta_7| = 28$ and $|\Theta_{11}| = 992$).

**(2)** Since $\mathcal{R}_{\mathrm{spc}}(\Sigma) \subseteq \mathcal{R}_{\sec > 0}(\Sigma) \subseteq \mathcal{R}^+(\Sigma)$ are $\mathrm{Diff}(\Sigma)$-invariant subspaces, passing to quotients by $\mathrm{Diff}(\Sigma)$ yields continuous maps
$$\mathcal{M}_{\mathrm{spc}}(\Sigma) \xrightarrow{\;i_1\;} \mathcal{M}_{\sec > 0}(\Sigma) \xrightarrow{\;i_2\;} \mathcal{M}_{\mathrm{psc}}(\Sigma),$$
inducing maps on path components
$$\pi_0(\mathcal{M}_{\mathrm{spc}}(\Sigma)) \xrightarrow{\;(i_1)_*\;} \pi_0(\mathcal{M}_{\sec > 0}(\Sigma)) \xrightarrow{\;(i_2)_*\;} \pi_0(\mathcal{M}_{\mathrm{psc}}(\Sigma)).$$
By Cited Theorem B (`arXiv:2612.12971`), there exists an infinite family $\{g_m\}_{m \ge 1} \subset \mathcal{R}_{\mathrm{spc}}(\Sigma)$ whose images in $\mathcal{M}_{\mathrm{psc}}(\Sigma)$ lie in pairwise distinct path components. Hence the composite $(i_2)_* \circ (i_1)_*$ has infinite image, which forces all three sets $\pi_0(\mathcal{M}_{\mathrm{spc}}(\Sigma))$, $\pi_0(\mathcal{M}_{\sec > 0}(\Sigma))$, and $\pi_0(\mathcal{M}_{\mathrm{psc}}(\Sigma))$ to be infinite. The statement for $\mathcal{C}_{\ge 0}(\Sigma)$ is directly part of Cited Theorem B.

**(3)** For each $\Sigma$ in the dimension-$7$ and dimension-$11$ families of Cited Theorem B, the Kreck–Stolz $s$-invariant $s : \pi_0(\mathcal{M}_{\mathrm{psc}}(\Sigma)) \to \mathbb{Q}/\mathbb{Z}$ takes the same set of values on the image of $\mathcal{M}_{\mathrm{spc}}(\Sigma)$ as on all of $\mathcal{M}_{\mathrm{psc}}(\Sigma)$. Thus $s(\mathcal{M}_{\mathrm{spc}}(\Sigma)) = s(\mathcal{M}_{\mathrm{psc}}(\Sigma))$, proving surjectivity onto the $s$-invariant image. $\blacksquare$

Crossing Theorem 2.1 with `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover` (Theorem 2.2) yields a clean four-tier classification hierarchy:

**Theorem 2.2 (Four-Regime Manifold-Classification Cutoff).**
*In dimensions $n \ge 5$ (and $n = 4b+3 \ge 7$ for Regime II), manifold classification exhibits four strictly separated complexity regimes:*

| Regime | Class of Objects | $\pi_1$ & Assembly Status | Classification / Moduli Complexity | Witness |
| :--- | :--- | :--- | :--- | :--- |
| **I (Finite Smooth Type)** | Oriented smooth homotopy $n$-spheres $\Sigma \in \Theta_n$ | $\pi_1 = 1$; all assembly maps are isomorphisms, $\mathrm{Wh} = 0$ | **Finite cardinality** ($|\Theta_n| < \infty$) | Kervaire–Milnor (1963) |
| **II (Infinite Geometric Moduli at $\pi_1 = 1$)** | Positively curved / PSC / conformal metrics on $\Sigma \in \Theta_{4b+3}$ | $\pi_1 = 1$; all $\pi_1$-obstructions vanish identically | **Infinite $\pi_0$** (full Kreck–Stolz $s$-range in dims $7, 11$; noncompact $\mathcal{C}_{\ge 0}$ components) | Theorem 2.1 (`arXiv:2612.12971`) |
| **III (Loop Undecidability under Full FJ)** | Closed smooth $n$-manifolds ($n \ge 4$) realizing $\pi_1 = \Gamma_{\mathrm{Kh}}$ (or $\Gamma_{\mathrm{Kh}} \times \Gamma_{\mathrm{OAI}}$) | Amenable/solvable $\Gamma_{\mathrm{Kh}}$; Full Farrell–Jones & Novikov hold (torsion-free $\mathrm{Wh} = 0$) | **$\Sigma^0_1$-complete** loop contractibility | `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover` (Thm 2.2) |
| **IV (General Homeomorphism / Diffeomorphism)** | Closed smooth $n$-manifolds ($n \ge 4$) | Arbitrary finitely presented $\pi_1$ | **$\Sigma^0_1$-complete** homeomorphism and diffeomorphism problem | Markov (1958) |

*Proof.* Regime I is Kervaire–Milnor (1963); Regime II is Theorem 2.1 (`arXiv:2612.12971`); Regime III is `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover`, Theorem 2.2 (via Kharlampovich 1981 and Wegner 2015 / Bartels–Lück 2012); and Regime IV is Markov's undecidability theorem (1958). The separation between Regimes I and II occurs on the *exact same* underlying smooth manifolds $\Sigma$ (with $\pi_1(\Sigma) = 1$), demonstrating that infinite-component moduli complexity does not require nontrivial fundamental group. $\blacksquare$

---

## Part III: Brieskorn Singularity Links and the $(p, q, r)$ Arithmetic–Spectral–Heegaard Trichotomy

### 3.1 Cited Input (`arXiv:2612.13559`)

For pairwise coprime integers $2 \le p < q < r$, the **Brieskorn integral homology sphere** is the singularity link
$$\Sigma(p, q, r) := \{ (z_1, z_2, z_3) \in \mathbb{C}^3 : z_1^p + z_2^q + z_3^r = 0 \} \cap S^5.$$
Its Seifert fibration has base $2$-orbifold $S^2(p, q, r)$ with orbifold Euler characteristic
$$\chi_{\mathrm{orb}}(S^2(p, q, r)) = \frac{1}{p} + \frac{1}{q} + \frac{1}{r} - 1 = -\frac{D(p, q, r)}{pqr}, \qquad D(p, q, r) := pqr - pq - pr - qr.$$

> **Cited Theorem C (Carlos A. Cadavid & Juan D. Vélez, `arXiv:2612.13559`).**
> *Let $2 \le p < q < r$ be pairwise coprime integers such that the base orbifold $S^2(p, q, r)$ is hyperbolic (i.e., $D = pqr - pq - pr - qr > 0$), and equip $\Sigma(p, q, r)$ with the fixed curvature-normalized locally homogeneous $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ metric. Set $h := pq / D$. Then:*
> 1. *The first positive eigenvalue of the Laplace–Beltrami operator on $\Sigma(p, q, r)$ is $\lambda_1(\Sigma(p, q, r)) = h + h^2$, with $2$-dimensional real eigenspace spanned by the real and imaginary parts of a holomorphic mode of Seifert weight $pq$. (The spectral proof is analytic for $r \ge 200$ and computer-assisted via arithmetic exclusions and polynomial positivity certificates for $r < 200$.)*
> 2. *Every nonzero real first eigenfunction $f_1$ is an index-ordered Morse function with Morse signature (counts of critical points of indices $0, 1, 2, 3$):*
>    $$\mathrm{MorseSig}(f_1) = \begin{cases} (2, q, q, 2) & \text{if } p = 2, \\ (p+q, pq, pq, p+q) & \text{if } p \ge 3. \end{cases}$$
> 3. *Its nodal set $f_1^{-1}(0)$ is the horizontal Heegaard surface at the exceptional fiber of order $r$, of genus $g_{\mathrm{nodal}}(p, q, r) = (p-1)(q-1)$ (whereas the minimum Heegaard genus of $\Sigma(p, q, r)$ is $2$). This Heegaard splitting is strongly irreducible whenever $r > pq$. Consequently, for an open dense set of real $L^2$ initial data, the mean level of the heat evolution eventually realizes this splitting, selecting strongly irreducible Heegaard surfaces of unbounded genus on genus-two homology spheres (requiring no finite computation).*

### 3.2 The $(p, q, r)$ Arithmetic–Spectral–Heegaard Trichotomy and Spectral–Morse Rigidity

Notice that the exact same invariant $\chi(p, q, r) = 1/p + 1/q + 1/r - 1$ governs the **generalized Fermat equation** $a x^p + b y^q = c z^r$ in the Manin hierarchy (`EffectivePellSUnitAndBlueprintManinCrossover` Theorem 4 and `EuclideanSignaturesAndTheCMGenusOneLayer`):
- **Spherical ($\chi > 0$):** genus-$0$ parametrizations.
- **Euclidean ($\chi = 0$):** the CM genus-one layer (`EuclideanSignaturesAndTheCMGenusOneLayer`), comprising $(2,3,6)$, $(2,4,4)$, and $(3,3,3)$.
- **Hyperbolic ($\chi < 0$):** finite primitive solution sets (Darmon–Granville 1995), and uniformly decidable variable-exponent fixed-support generalized Fermat under `(H-FermatFS)` (`EffectivePellSUnitAndBlueprintManinCrossover`, Theorem 4).

Crossing this arithmetic trichotomy with Cited Theorem C (`arXiv:2612.13559`) yields sharp exact laws on the Brieskorn singularity-link side:

**Theorem 3.1 (Arithmetic–Spectral–Heegaard Trichotomy and Spectral–Morse Rigidity).**
*Assume Cited Theorem C (`arXiv:2612.13559`). For pairwise coprime integers $2 \le p < q < r$, write $g := g_{\mathrm{nodal}}(p, q, r) = (p-1)(q-1) \ge 2$:*
1. *(Exact Trichotomy on Integral Homology Spheres)*
   - **Spherical ($\chi > 0$):** $(2, 3, 5)$ is the **unique** pairwise coprime triple (the Poincaré homology sphere, $S^3$-geometry).
   - **Euclidean ($\chi = 0$):** **Empty** among pairwise coprime triples — the CM genus-one Euclidean stratum $\{(2,3,6), (2,4,4), (3,3,3)\}$ is completely disjoint from integral-homology-sphere Brieskorn links.
   - **Hyperbolic ($\chi < 0$):** Every other pairwise coprime triple $2 \le p < q < r$ is hyperbolic ($D = (g-1)r - pq > 0$), with $\widetilde{\mathrm{SL}_2(\mathbb{R})}$ geometry and
     $$h(p, q, r) = \frac{1}{r \cdot |\chi_{\mathrm{orb}}(S^2(p, q, r))|} = \frac{pq}{(g-1)r - pq}, \qquad \lambda_1(\Sigma(p, q, r)) = h + h^2.$$
2. *(Unique Hurwitz Spectral Maximum, Explicit Spectral Gap, and $O(1/r)$ Collapse)* Over all hyperbolic Brieskorn homology spheres, $\lambda_1(\Sigma(p, q, r))$ attains its **unique global maximum** at the Hurwitz triple $(2, 3, 7)$, where
   $$\lambda_1(\Sigma(2, 3, 7)) = 42 = \frac{1}{|\chi_{\mathrm{orb}}(S^2(2, 3, 7))|},$$
   separated by an explicit spectral gap from all other hyperbolic triples: for every hyperbolic $(p, q, r) \neq (2, 3, 7)$,
   $$\lambda_1(\Sigma(p, q, r)) \le \frac{66}{25} = 2.64,$$
   with equality uniquely at $(2, 3, 11)$. For any fixed coprime $2 \le p < q$, as $r \to \infty$ ($\gcd(r, pq) = 1$), $\lambda_1(\Sigma(p, q, r)) = \frac{pq}{g - 1} r^{-1} + O_{p,q}(r^{-2}) \to 0$ while $g_{\mathrm{nodal}}$ remains fixed at $(p-1)(q-1)$.
3. *(Exact Spectral Strong-Irreducibility Criterion)* The heat-flow-selected horizontal Heegaard splitting of $\Sigma(p, q, r)$ satisfies the strong-irreducibility threshold $r > pq$:
   - automatically for **every** hyperbolic triple with $g = 2$ (i.e., $(2, 3, r)$ with $r \ge 7$, $\gcd(r, 6) = 1$); and
   - for $g \ge 3$, **if and only if** the purely spectral inequality
     $$\lambda_1(\Sigma(p, q, r)) < \frac{g - 1}{(g - 2)^2}$$
     holds.
4. *(Effective Spectral–Morse Rigidity)*
   - Given $(\lambda_1(\Sigma(p, q, r)), g_{\mathrm{nodal}}) \in \mathbb{Q}_{>0} \times \mathbb{Z}_{\ge 2}$, there are at most $d(g_{\mathrm{nodal}})/2$ hyperbolic Brieskorn homology spheres realizing this pair (where $d(\cdot)$ is the divisor function), and all of them are **effectively computable**.
   - Given $(\lambda_1(\Sigma(p, q, r)), \mathrm{MorseSig}(f_1))$, the triple $(p, q, r)$ — and hence the **oriented diffeomorphism type** of $\Sigma(p, q, r)$ — is **uniquely and effectively determined**.

*Proof.*
**(1)** Let $2 \le p < q < r$ be pairwise coprime.
- If $p = 2, q = 3$, then $\gcd(r, 6) = 1$ and $r \ge 5$: at $r = 5$, $\chi = 1/2 + 1/3 + 1/5 - 1 = 1/30 > 0$ (spherical); for all $r \ge 7$, $\chi \le 1/2 + 1/3 + 1/7 - 1 = -1/42 < 0$ (hyperbolic).
- If $p = 2, q \ge 5$ (odd), then $r \ge 7$ and $\chi \le 1/2 + 1/5 + 1/7 - 1 = -11/70 < 0$ (hyperbolic).
- If $p \ge 3$, then $q \ge 4, r \ge 5$, so $\chi \le 1/3 + 1/4 + 1/5 - 1 = -13/60 < 0$ (hyperbolic).
Hence $(2, 3, 5)$ is uniquely spherical, the Euclidean stratum is empty among pairwise coprime triples, and all other triples are hyperbolic. Observe that $pq - p - q = (p-1)(q-1) - 1 = g - 1 \ge 1$ (since $p \ge 2, q \ge 3 \implies g \ge 2$). Thus
$$D = pqr - pq - pr - qr = (pq - p - q)r - pq = (g - 1)r - pq,$$
and since $D = pqr \cdot |\chi_{\mathrm{orb}}(S^2(p, q, r))|$, we obtain $h = \frac{pq}{D} = \frac{1}{r \cdot |\chi_{\mathrm{orb}}|} = \frac{pq}{(g-1)r - pq}$.

**(2)** Since $h \mapsto h + h^2$ is strictly increasing on $(0, \infty)$, maximizing $\lambda_1$ is equivalent to minimizing
$$\frac{1}{h} = \frac{(g-1)r - pq}{pq} = r\left(1 - \frac{1}{p} - \frac{1}{q}\right) - 1.$$
Check the three cases:
- **$p = 2, q = 3$:** $1/h = r/6 - 1$. At $r = 7$, $1/h = 1/6 \implies h = 6 \implies \lambda_1 = 6 + 36 = 42 = 1/|\chi_{\mathrm{orb}}(S^2(2,3,7))|$. At $r = 11$, $1/h = 5/6 \implies h = 6/5 \implies \lambda_1 = 6/5 + 36/25 = 66/25$. For $r \ge 13$, $1/h \ge 7/6 > 5/6$, so $\lambda_1 < 66/25$.
- **$p = 2, q \ge 5$:** $r \ge q + 2 \ge 7$ and $1 - 1/2 - 1/q \ge 3/10$, so $1/h \ge 21/10 - 1 = 11/10 > 5/6$, giving $h \le 10/11 < 6/5$ and $\lambda_1 < 66/25$.
- **$p \ge 3$:** $q \ge 4, r \ge 5$ and $1 - 1/p - 1/q \ge 5/12$, so $1/h \ge 25/12 - 1 = 13/12 > 5/6$, giving $h \le 12/13 < 6/5$ and $\lambda_1 < 66/25$.
Thus $(2, 3, 7)$ uniquely achieves $\lambda_1 = 42$ and $(2, 3, 11)$ uniquely achieves the second-largest value $66/25$. For fixed $(p, q)$ as $r \to \infty$, $h = \frac{pq}{(g-1)r - pq} = \frac{pq}{g-1}r^{-1} + O_{p,q}(r^{-2})$, so $\lambda_1 = h + h^2 = \frac{pq}{g-1}r^{-1} + O_{p,q}(r^{-2}) \to 0$.

**(3)** For $g = 2$, $(p, q) = (2, 3)$ and $pq = 6$, while every hyperbolic $r$ coprime to $6$ satisfies $r \ge 7 > 6 = pq$. For $g \ge 3$, we have $g - 2 \ge 1$ and $g - 1 \ge 2$, so
$$r > pq \iff (g-1)r - pq > (g-1)pq - pq = (g-2)pq \iff D > (g-2)pq \iff h = \frac{pq}{D} < \frac{1}{g-2}.$$
By strict monotonicity of $h \mapsto h + h^2$ on $(0, \infty)$, this is equivalent to
$$\lambda_1 = h + h^2 < \frac{1}{g-2} + \frac{1}{(g-2)^2} = \frac{g - 1}{(g - 2)^2}.$$

**(4)** From $\lambda_1 = h + h^2$ and $h > 0$, $h$ is uniquely recovered as $h = \frac{-1 + \sqrt{1 + 4\lambda_1}}{2} \in \mathbb{Q}_{>0}$. Given $g = (p-1)(q-1) \ge 2$, factoring $g$ yields at most $d(g)/2$ ordered pairs $(p-1, q-1)$ with $1 \le p-1 < q-1$ and $\gcd(p, q) = 1$. For each such pair $(p, q)$, the relation $h = \frac{pq}{(g-1)r - pq}$ solves uniquely for
$$r = \frac{pq(1 + h^{-1})}{g - 1},$$
which we test for integrality, $r > q$, and $\gcd(r, pq) = 1$. This effectively lists all at most $d(g)/2$ solutions.

If instead $(\lambda_1, \mathrm{MorseSig}(f_1))$ is given, write $\mathrm{MorseSig}(f_1) = (c_0, c_1, c_2, c_3)$. By Cited Theorem C(2):
- If $c_0 = 2$, then necessarily $p = 2$ (since $p \ge 3, q \ge 4 \implies p + q \ge 7 > 2$) and $q = c_1$.
- If $c_0 > 2$, then $p \ge 3$, $p + q = c_0$, and $pq = c_1$, so $p < q$ are uniquely recovered as the two roots $\frac{c_0 \mp \sqrt{c_0^2 - 4c_1}}{2}$ of $X^2 - c_0 X + c_1 = 0$.
In both cases $(p, q)$ is uniquely and effectively recovered, hence $g = (p-1)(q-1)$ and $r = \frac{pq(1 + h^{-1})}{g-1}$ are uniquely and effectively determined. By Neumann–Raymond (1978), the unordered triple $\{p, q, r\}$ determines $\Sigma(p, q, r)$ up to oriented diffeomorphism. $\blacksquare$

---

## Part IV: Weaving Knots, Torus-Knot Genus Contrast, and Branched-Cover Obstruction Ceilings

### 4.1 Named Conditional Hypothesis `(H-Weaving)` (`hexagon:2612.00897`)

We isolate the claims of `hexagon:2612.00897` (an unaudited AI-written preprint, `status: published`, `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`) as a single explicit black-box hypothesis:

- **`(H-Weaving)` (from `hexagon:2612.00897`):** For the weaving knots $W(p, q)$ with $p \ge 3$, $q \ge 2$, and $\gcd(p, q) = 1$:
  1. $u(W(p, q)) \le g(W(p, q))$, and $g_4(W(p, q)) = g(W(p, q))$ if and only if $(p, q) = (3, 2)$ (the figure-eight knot).
  2. For every odd $p \ge 3$, $g_4(W(p, q)) \le \min\{(p-1)/2,\; q-1\}$.
  3. For $q = 2$ ($p \ge 3$ odd), $W(7, 2)$ is smoothly slice ($g_4(W(7, 2)) = 0$), and $g_4(W(p, 2)) = 1$ for all other odd $p \ge 3$. For $p = 3$ and every even $q$ coprime to $3$, $g_4(W(3, q)) = 1$.
  4. For every fixed even $p \ge 4$, $g_4(W(p, q)) = q/2 + O_p(1)$ as $q \to \infty$ ($\gcd(p, q) = 1$).

### 4.2 Weaving-vs-Torus Genus Dichotomy and Branched-Cover Obstructions

Let $T(p, q)$ denote the $(p, q)$-torus knot (the link in $S^3$ of the plane-curve singularity $z_1^p + z_2^q = 0$) and $W(p, q)$ the alternating weaving knot obtained as the closure of the $p$-strand alternating braid $(\sigma_1 \sigma_2^{-1} \sigma_3 \cdots \sigma_{p-1}^{(-1)^p})^q$.

**Theorem 4.1 (Weaving-Knot Parity Dichotomy, Torus-Knot Contrast, and Branched-Cover Obstruction Ceiling).**
*Let $p \ge 3$ and $q \ge 2$ be coprime integers.*
1. *(Unconditional Genus Coincidence)* The Seifert genus of the weaving knot $W(p, q)$ satisfies
   $$g(W(p, q)) = \frac{(p-1)(q-1)}{2} = g(T(p, q)) = \frac{1}{2} g_{\mathrm{nodal}}(\Sigma(p, q, r))$$
   (for every $r > q$ coprime to $pq$).
2. *(Conditional on `hexagon:2612.00897`: Sharp Parity Dichotomy vs. Torus-Knot Rigidity and Concordance-Obstruction Ceiling)* Assume `(H-Weaving)`. Whereas torus knots satisfy $g_4(T(p, q)) / g(T(p, q)) \equiv 1$ for all coprime $(p, q)$ (Kronheimer–Mrowka 1993), weaving knots satisfy $g_4(W(p, q)) < g(W(p, q))$ for every $(p, q) \neq (3, 2)$ and exhibit a sharp parity dichotomy as $q \to \infty$ ($\gcd(p, q) = 1$):
   $$\lim_{\substack{q \to \infty \\ \gcd(p,q)=1}} \frac{g_4(W(p, q))}{g(W(p, q))} = \begin{cases} 0 & \text{if } p \ge 3 \text{ is odd}, \\[4pt] \dfrac{1}{p - 1} & \text{if } p \ge 4 \text{ is even}. \end{cases}$$
   In particular, for every fixed odd $p \ge 3$ and all $q \ge 2$ coprime to $p$, **every** smooth slice-genus lower bound — including all Levine–Tristram signatures $|\sigma_\omega(W(p,q))|/2$, Ozsváth–Szabó's $|\tau(W(p,q))|$, Rasmussen's $|s(W(p,q))|/2$, and all prime-power branched-cover linking-form / Casson–Gordon slice-genus obstructions — is **uniformly bounded above by $(p-1)/2$** (and by $1$ for $p = 3$, $q$ even coprime to $3$), even as $g(W(p, q)) = \frac{p-1}{2}(q-1) \to \infty$.
3. *(Conditional on `hexagon:2612.00897` + `arXiv:2612.12781`: Metabolic Tower Rigidity for $W(7, 2)$)* Assume `(H-Weaving)` and Cited Theorem A (`arXiv:2612.12781`). Then $W(7, 2)$ has $g(W(7, 2)) = 3$ and $g_4(W(7, 2)) = 0$; consequently, its double-cover linking form $\lambda_2$ is metabolic (representing $0$ in the Witt group $W(\mathbb{Q}/\mathbb{Z})$), and by Theorem 1.1(2) this single metabolic form together with the Alexander module $A(W(7, 2))$ rigidly determines the entire finite-homology cyclic branched-cover linking-form tower $\mathcal{L}_{\mathrm{br}}(W(7, 2))$.

*Proof.*
**(1)** The standard diagram of $W(p, q)$ as the closure of the $p$-strand alternating braid $(\sigma_1 \sigma_2^{-1} \cdots \sigma_{p-1}^{(-1)^p})^q$ is a reduced alternating diagram (no nugatory crossings since $p \ge 3, q \ge 2$) with $c = q(p-1)$ crossings and $s = p$ Seifert circles. By the Crowell–Murasugi theorem (1959), Seifert's algorithm on a reduced alternating diagram yields a minimal-genus Seifert surface, so
$$g(W(p, q)) = \frac{c - s + 1}{2} = \frac{q(p-1) - p + 1}{2} = \frac{(p-1)(q-1)}{2}.$$
This equals $g(T(p, q)) = \frac{(p-1)(q-1)}{2}$ and $\frac{1}{2} g_{\mathrm{nodal}}(\Sigma(p, q, r))$ from Cited Theorem C(3).

**(2)** Assume `(H-Weaving)`. By Kronheimer–Mrowka (1993), $g_4(T(p, q)) = g(T(p, q)) = \frac{(p-1)(q-1)}{2}$ for all coprime $(p, q)$. By `(H-Weaving)`(1), $g_4(W(p, q)) < g(W(p, q))$ for all $(p, q) \neq (3, 2)$.
- If $p \ge 3$ is fixed and odd, `(H-Weaving)`(2) gives $0 \le g_4(W(p, q)) \le (p-1)/2$, so
  $$0 \le \frac{g_4(W(p, q))}{g(W(p, q))} \le \frac{(p-1)/2}{(p-1)(q-1)/2} = \frac{1}{q - 1} \longrightarrow 0 \quad (q \to \infty).$$
  Since every concordance-invariant lower bound on $g_4(K)$ (Levine–Tristram $|\sigma_\omega(K)|/2$, $|\tau(K)|$, $|s(K)|/2$, and branched-cover linking-form / Casson–Gordon obstructions) is bounded above by $g_4(K)$, each is uniformly bounded above by $(p-1)/2$ (and by $1$ for $p = 3$, $q$ even coprime to $3$ by `(H-Weaving)`(3)).
- If $p \ge 4$ is fixed and even, `(H-Weaving)`(4) gives $g_4(W(p, q)) = q/2 + O_p(1)$, so
  $$\frac{g_4(W(p, q))}{g(W(p, q))} = \frac{q/2 + O_p(1)}{(p-1)(q-1)/2} = \frac{1}{p - 1} + O_p\left(\frac{1}{q}\right) \longrightarrow \frac{1}{p - 1} \quad (q \to \infty).$$

**(3)** By (1), $g(W(7, 2)) = (7-1)(2-1)/2 = 3$. By `(H-Weaving)`(3), $W(7, 2)$ is smoothly slice ($g_4(W(7, 2)) = 0$), so its double branched cover $\Sigma_2(W(7, 2))$ bounds a rational homology $4$-ball (the double branched cover of $D^4$ along a smooth slice disk); by Poincaré–Lefschetz duality, the kernel of $H_1(\Sigma_2(W(7, 2))) \to H_1(\Sigma_2(D^4, \Delta))$ is a metabolizer for $\lambda_2$, so $\lambda_2$ is metabolic. By Theorem 1.1(2) (via `arXiv:2612.12781`), $A(W(7, 2))$ and $\lambda_2$ determine the entire finite-homology linking-form tower $\mathcal{L}_{\mathrm{br}}(W(7, 2))$. $\blacksquare$

---

## Open Questions

1. **Polynomial-time equivariant linking-form isomorphism:** Theorem 1.1(1) shows unconditional decidability of $\mathbb{Z}/k\mathbb{Z}$-equivariant linking-form isomorphism on finite abelian groups by finite enumeration. Can Politarczyk's blockwise classification (`arXiv:2612.12781`) be turned into a polynomial-time algorithm (given the prime factorization of $|T|$) across both regular and singular blocks?
2. **Decidability of $\pi_0(\mathcal{M}_{\sec > 0}(\Sigma))$ recognition:** On homotopy $7$- and $11$-spheres where `arXiv:2612.12971` realizes infinitely many components of $\mathcal{M}_{\sec > 0}(\Sigma)$ with full Kreck–Stolz $s$-invariant range, is the $s$-invariant (a computable $\mathbb{Q}/\mathbb{Z}$ invariant on explicit coboundings) complete on the strongly positively curved moduli components, or do infinitely many components share the same $s$-invariant?
3. **Purely spectral rigidity of $\Sigma(p, q, r)$ without Morse signature:** Theorem 3.1(4) proves that $(\lambda_1, \mathrm{MorseSig}(f_1))$ uniquely determines $(p, q, r)$, while $(\lambda_1, g_{\mathrm{nodal}})$ leaves at most $d(g_{\mathrm{nodal}})/2$ possibilities. Does the single rational number $\lambda_1(\Sigma(p, q, r))$ alone have finite fibers, or can infinitely many hyperbolic triples $(p, q, r)$ share the exact same first eigenvalue $h + h^2$?
4. **Independent audit of `(H-Weaving)`:** Because `hexagon:2612.00897` is unaudited and relies on switch constructions and tree-search witnesses for finite base cases, an independent mathematical verification of `(H-Weaving)` would make Theorem 4.1(2)–(3) unconditional.

---

## References and Credits

- **Wojciech Politarczyk**, *Rigidity of linking forms of higher branched covers*, `arXiv:2612.12781` (2026).
- **Fuquan Fang, Kefeng Liu, Liangdi Zhang**, *Infinitely many components of moduli spaces of positively curved metrics on homotopy spheres*, `arXiv:2612.12971` (2026).
- **Carlos A. Cadavid, Juan D. Vélez**, *First Eigenfunctions and Horizontal Heegaard Splittings of Brieskorn Homology Spheres*, `arXiv:2612.13559` (2026).
- **Yao Liu (sponsor)**, *Unknotting number and smooth slice genus of weaving knots*, `hexagon:2612.00897` (2026; AI-written, unaudited; used strictly as named conditional hypothesis `(H-Weaving)`).
- **C. T. C. Wall**, *Quadratic forms on finite groups, and related topics*, Topology 2 (1963), 281–298; **A. Kawauchi, S. Kojima**, *Algebraic classification of linking pairings on 3-manifolds*, Math. Ann. 253 (1980), 29–42.
- **M. A. Kervaire, J. W. Milnor**, *Groups of homotopy spheres: I*, Ann. of Math. 77 (1963), 504–537.
- **W. D. Neumann, F. Raymond**, *Seifert manifolds, plumbing, $\mu$-invariant and orientation reversing maps*, Lecture Notes in Math. 664 (1978), 163–196.
- **R. H. Crowell**, *Genus of alternating link types*, Ann. of Math. 69 (1959), 258–275; **K. Murasugi**, *On the genus of the alternating knot I, II*, J. Math. Soc. Japan 10 (1958).
- **P. B. Kronheimer, T. S. Mrowka**, *Gauge theory for embedded surfaces, I*, Topology 32 (1993), 773–826.
- **Related packages:** `EffectivePellSUnitAndBlueprintManinCrossover`, `EuclideanSignaturesAndTheCMGenusOneLayer`, `GroupStabilityAssemblyMapsAndK1ObstructionManinCrossover`.
