Lean proofs obtained and formalized with use of AI models, namely some combination of Claude Opus 5/5.5, Claude Fable 5/5.1, GPT-5.6 Sol and GPT-6 Astra.
I've tried to assert the novelty of these proofs: all are pending comprehensive human validation and formal writeups.
Each Lean file imports only Mathlib.

<!-- manin-r-equivalence-wave7-2026:start -->
**Wave 7 — Eight further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four additional self-checked informal crossover theorems (bringing the cumulative corpus to **156 theorems across 52 distinct fields**) connecting `EightManinClassTheorems` and `UniversalManinREquivalence` to coding theory & Goppa codes (cyclic $[\ell, \ell-3, 4]_\ell$ MDS parity-check code $C(S_p)$ with exact covering radius $\rho = 3$ and $\ell-1$ deep-hole cosets vs. composite breakdown $d_H = 2$ and doubled-code MDS recovery, complete MDS vs. near-MDS classification of elliptic Goppa codes $C_L(D_p, mO)$ on $\langle P_p \rangle \setminus \{O\}$, and exact 4-level $\Pi^0_1 / \Pi^0_2 / \Sigma^0_3 / \Pi^0_3 / \Sigma^0_4$-complete Gilbert–Varshamov coding hierarchy), representation theory of finite groups of Lie type & Deligne–Lusztig theory (full $(\ell+4)^2$ Deligne–Lusztig decomposition and Gowers quasirandomness of $\pi_\ell(H) = \mathrm{SL}_2(\mathbb F_\ell)^2$, exact character table and sharp width-$3$ covering of $\Phi_{h_0} = ([U,V_1],[U,V_1])$ for $\ell \ge 7$ with exact failure at $\ell = 5$, and exact Deligne–Lusztig decomposition of $\mathbb C[V_p]$ with cuspidal concentration on $\mathrm{GL}_2(\mathbb F_\ell)^2$), Iwasawa theory & Selmer groups ($E(\mathbb Q_\infty)_{\mathrm{tors}} = \{O\}$ for all primes $p$, injective Mazur control and Rubin's Main Conjecture forced $(T)$-divisibility $\lambda_p(E) \ge 1$, tower invariance with exact local–global $\operatorname{Th}(\mathbb N, +, \cdot)$ to $\operatorname{Th}_2(\mathbb N)$ jump, and $X(\operatorname{Alb}_{Y_{\mathrm{univ}}}/\mathbb Q_\infty) \cong X(J_C/\mathbb Q_\infty)^{\oplus N}$ with zero Kummer image on $Z_{\mathrm{univ}}$), Arakelov geometry & Faltings heights (exact Chowla–Selberg Faltings heights of $E$ and $B = E^{10}$, exact quartic height law $d_2 \widehat h_E(P) m^4 + \cdots$ with real Haar equidistribution, explicit Bogomolov height gap $\ge 2\widehat h_E(P)$ vs. complex small-point avoidance of $i(E^2(\mathbb R))$, and Raynaud–Ullmo–Zhang Bogomolov rigidity vs. total Arakelov blindness on $Z_{\mathrm{univ}}$), graph limits & sofic entropy (Benjamini–Schramm dichotomy $\mathbb Z$ vs. $\operatorname{Cay}(H, S_H^{\pm 1})$ with Hatami–Lovász–Szegedy local–global separation, geometric sofic approximation $\Sigma_{\mathrm{Manin}}$ of non-finitely-presentable $H$ with Bowen–Kerr–Li entropy $H(\kappa)$ vs. $-\infty$ non-strongly-ergodic collapse, and $O(\ell^{-1})$ cut-norm convergence of $\Gamma_\ell^{\mathrm{sum}}$ to $W_{1/2}$ + 3-tier graphon complexity), Homotopy Type Theory & Univalent Foundations (higher inductive Manin $R$-chain groupoid $\mathcal R_Y$ with encode–decode $\mathrm{RedWalk}$ classification and explicit $F_2 \hookrightarrow \pi_1(\mathcal R_Y)$ without spanning trees, decidable-equality–section equivalence and $\mathbf{sSet}$/$\mathbf{cAsm}$ independence for $Q_R$, and constructive split support for $\mathrm{Wit}_L(e, n)$ vs. $\Sigma^0_1\text{-}\mathsf{LEM}$ calibration and $\mathsf{WLPO}$ refutation), game theory & mechanism design (polarized coordination PNE welfare-loss dichotomy $2/\ell$ vs. $\ge 2\varepsilon_0\alpha(1-\alpha)$ and Wardrop cost dichotomy $\Theta(\ell^2)$ vs. $\Theta((\log\ell)^2)$, 4-level $\Sigma^0_1/\Pi^0_1/\Pi^0_2/\Sigma^0_3$ completeness for PNE, Core, DSIC, and repeated games, and Arrow–Kirman–Sondermann ultrafilters vs. Computable Social-Choice Collapse on $A_\infty \subset Q_R$), and stochastic processes & cutoff mixing (Jacobi-theta non-cutoff profile and exact $\frac{1}{2}N_p(N_p-1)$ cover time on $\mathcal G_p^{\mathrm{arith}}$ vs. $\Theta(\log N_p)$ mixing and exact Green-weighted $(G_H(1,1)+o(1))n_p\log n_p$ cover time on $\mathcal G_p^{\mathrm{grp}}$, uniform TV cutoff on $Y^d$ across all $N_p \ge 3$, and null recurrence vs. Kesten transience + 3-tier 0–1 hitting/recurrence/absorption complexity). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave7/README.md)
<!-- manin-r-equivalence-wave7-2026:end -->


<!-- manin-r-equivalence-wave6-2026:start -->
**Wave 6 — Eight further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four additional self-checked informal crossover theorems (bringing the cumulative corpus to **132 theorems across 44 distinct fields**) connecting `EightManinClassTheorems` and `UniversalManinREquivalence` to additive combinatorics & Gowers norms (exact closed-form $E_2(S_p)$ across all good primes, Sidon iff $N_p = \ell$ odd prime, $3S_p = G_p$ threshold $\ell \ge 5$, $s$-cube minimization vs. 1D quadratic phase $\|\psi_{p,\chi}\|_{U^2} = \ell^{-1/4}, \|\psi_{p,\chi}\|_{U^3} = 1$, characteristic-zero $k$-fold sumset phase transition $\Theta(N^2) \to \Theta(N^3/\sqrt{\log N}) \to \Theta_k(N^3)$, and $\Pi^0_1 <_m \Pi^0_2 <_m \Sigma^0_3$ Szemerédi complexity hierarchy), harmonic analysis & Fourier restriction (flat Gauss-sum spectrum, exact sharp $L^2 \to L^4$ extension / $L^{4/3} \to L^2$ restriction constant $(2-1/\ell)^{1/4} \to 2^{1/4}$ with phase-independent extremizers, $U$-set vs. Rajchman $M_0$-set dichotomy on $K_e$, and strong convergence vs. $\|T_N - P_0\|_{L^2 \to L^2} = 1$ vs. unconditional Sobolev power-saving decay), homological mirror symmetry & SYZ (explicit mirror $\check T = \mathcal T_{\mathcal U} \circ (\check T_0)_*$ collapsing $\{(mP, m^2P)\}$ to a single SYZ fibre $L_0$ while shearing $L_{\mathcal L}$ to $HF^1 \cong \mathbb C^{4n^2}$, all-genus descendant GW vanishing on $Y_{\mathbb C}$ and small $QH^*$ collapse on $Y_{\mathrm{univ},\mathbb C}$, and fourfold ambient mirror/SYZ obstruction vs. embedded special Lagrangian $T^{10}$-fibration on $B_{\mathbb C} = E_{\mathbb C}^{10}$), algebraic statistics & information geometry (non-prime modular lattice ideal $I_{\mathcal L_p}$ with exact minimum Markov basis degree $3$ and squarefree threshold $\ell = 7$, exact Birch MLE boundary/threshold $3$, unconditional $O_R(N^{-1/(2\mu)}(\log N)^{1/2})$ $C^j$-convergence of Fisher–Rao geometry, and exact $I(K \| \mu_E) = -\log\mu_E(K)$ 3-tier complexity), differential Galois theory & $\mathcal D$-modules ($\operatorname{Gal}_\partial(L/K_E) \cong \mathbb G_a(\mathbb C)$ and non-elementarity of the elliptic logarithm, total Gauss–Manin blindness of $\pi_L$ paired with Kashiwara $\mathcal D$-module faithfulness of $i_+\mathcal O_{E^2_{\mathbb C}}$ vs. 13-dim Lefschetz collapse, and Tannakian classification of $\operatorname{MIC}(Y^N_{\mathbb C})$ and $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb C})$), $p$-adic analytic geometry & Chabauty–Kim (exact $p$-adic 1D Coleman-integral parabola $\log_E(y)\log_E(P) = \log_E(x)^2$ vs. 2D real Haar-1 closure, $p$-adic subanalytic & rigid-analytic inapproximability, and exact $Y_{\mathrm{univ}}(\mathbb Q_p)_n = \pi^{-1}(C(\mathbb Q_p)_n^N)$ with vanishing iterated Coleman integrals on $Z(\mathbb Q_p)$), spectral geometry & arithmetic QUE (quantitative Laplace–Beltrami eigenfunction equidistribution and uniform heat-kernel equilibration, exact metaplectic quantization of $\Phi_{h_0} = [U, V_1]^{\oplus 4} \in \Gamma(4)^{\oplus 4}$ with product-Hecke QUE $O(N^{-1/4+\varepsilon})$ vs. Lucas-sequence $15/16$ scarring, and continuum $\Delta_{E(\mathbb R)}$ limit / $\Theta(N_p^2)$ mixing on $\mathcal G_p^{\mathrm{arith}}$ vs. Salehi Golsefidy–Varjú spectral gap / $\Theta(\log N_p)$ mixing on $\mathcal G_p^{\mathrm{grp}}$), and topos theory & Hyland's Effective Topos (geometric universal surjection $\widehat{\Phi}_L \colon N \twoheadrightarrow \Sigma^N$ refuting LEM and WLPO, modest/non-projective/$\Sigma$-orthogonal universal $R$-quotient $Q_R$ in $\mathcal E\mathrm{ff}$, and Grothendieck finite-étale topos collapse vs. $\mathcal E\mathrm{ff}$ faithfulness). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave6/README.md)
<!-- manin-r-equivalence-wave6-2026:end -->


<!-- manin-r-equivalence-wave5-2026:start -->
**Wave 5 — Eight further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four additional self-checked informal crossover theorems connecting `EightManinClassTheorems` and `UniversalManinREquivalence` to étale fundamental groups & Grothendieck's Section Conjecture (slim $\pi_1^{\text{ét}}(Y_{\mathrm{univ}, \overline K}) \cong \widehat{\Pi_g}^N$, section-set bijection with single-packet collapse, exact finite étale descent formula $Y_{\mathrm{univ}}(\mathbb A_K)^{\mathrm{f\text{-}\acute et}} = \pi^{-1}(C^N(\mathbb A_K)^{\mathrm{f\text{-}\acute et}})$), automorphic forms & Hasse–Weil $L$-functions (exact CM Hecke Größßencharakter of conductor $(24)$ for $y^2 = x^3 - 2$, supersingular Legendre criterion for $N_p$, automorphic $L(H^1(B), s) = L(f_E, s)^{10}$, and pure Riemann-zeta low-degree $L$-functions on $Y$), rational homotopy theory & Sullivan minimal models (DGMS formality, $\pi_2 \cong \mathbb Z^2$ with $\pi_k \otimes \mathbb Q = 0$ for $3 \le k \le 18$, total homotopy collapse vs. $S^2$-factorization, and rational hyperbolicity of $Y_{\mathbb C}$), statistical mechanics & thermodynamic formalism (Fréchet-linear zero-transition pressure on $E^2(\mathbb R)$ vs. Bowen–Ruelle convexity and first-order phase transitions on $B_0(\mathbb R)$, exact closed-form rational Ruelle zeta function $\zeta_{\Phi_{h_0}}(z) \in \mathbb Q(z)$, and $\Pi^0_2$/$\Sigma^1_1$-complete zero-temperature ground states), symbolic dynamics (Sturmian $n+1$ and exact cubic $\Theta(n^3)$ factor complexity vs. mixing SFT $\Theta((9+4\sqrt{5})^{4n})$ and $\Pi^0_2$/$\Sigma^0_3$-complete $[2]$-invariant incidence subshifts), complex cobordism & Grothendieck–Riemann–Roch (exact $c(T_Y), c(T_{Y_{\mathrm{univ}}})$, diffeomorphic complex-cobordant twins with wild vs. trivial $R$-equivalence, bipolar normal-bundle splitting of edge conics, and exact GRR pushforwards), finite model theory & locality ($\Pi^0_1$-complete Geometric Trakhtenbrot Theorem for $\mathcal M_p$, unconditional Gaifman/Hanf locality impossibility, sharp 0–1 law failure, and $\Pi^0_1$-hard almost-sure theory), and matroid theory & sandpile groups ($\operatorname{Jac}(\mathcal G_p^{\mathrm{arith}}) \cong \langle P_p \rangle$ vs. $\exp(\Theta(N_p^6))$ explosion, $\Sigma^0_1$-complete common-circuit membership in $M(G_{\mathrm{wp}}(K))$, and Baker–Norine divisorial gonality $2$ vs. $\Theta(N_p^6)$). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave5/README.md)
<!-- manin-r-equivalence-wave5-2026:end -->


<!-- manin-r-equivalence-wave4-2026:start -->
**Wave 4 — Eight further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four additional self-checked informal crossover theorems connecting `EightManinClassTheorems`, `UniversalManinREquivalence`, and `StrangeConvexFour/Persistence.md` to derived categories & SODs (Bondal–Orlov rigidity and indecomposability of $D^b(Y_K)$ vs. explosion of Orlov's singularity category $D_{\mathrm{sg}}(Z_K)$ and Orlov blowup SODs), persistent homology & spectral expanders (Vietoris–Rips convergence recovering $2$-torus Betti numbers + 3-query matroid persistence, mod-$p$ Salehi Golsefidy–Varjú expander vs. zero-expansion cycle dichotomy, and 4-level barcode complexity hierarchy $\Sigma^0_1 < \Pi^0_2 < \Sigma^0_3 < \Sigma^1_1$), quantum information & nonlocal games (Slofstra LCS readout realizing $C_q \subsetneq C_{qc}$ via Higman's $H_4$, $\mathsf{MIP}^* = \mathsf{RE}$ single-fibre realization with mutual computable domination of $d_{\mathrm{ent}}$ and $R$-chain length, and $T$-invariant CPU channel collapse vs. Helstrom decay), reverse mathematics & proof complexity (exact $\mathsf{ACA}_0$ and $\Pi^1_1\text{-}\mathsf{CA}_0$ equivalences vs. unrelativized $\exists 0'$ and $\exists\mathcal O$, Dehn-function proof lower bounds, and Gödel speed-up on Manin non-equivalences), Diophantine geometry & complex hyperbolicity (Cartan entire-curve trapping, unconditional Green–Griffiths–Lang & Campana locus equality $\operatorname{Sp}_{\mathrm{alg}} = \operatorname{Sp}_{\mathrm{ent}} = \operatorname{Sp}_{\mathrm{Kob}} = Z_{\mathrm{univ}}$, and $S$-integral effectivity dichotomy via Coates's $p$-adic Baker bound), algebraic/Milnor $K$-theory & Suslin homology (total $Z_{\mathrm{univ}}$ collapse in $H_0^{\mathrm{Sus}}, K_n, A_0(-, K_n^M), SK_1, H^d_{\mathrm{Zar}}(-, \mathcal H^n_{\text{ét}})$ vs. Bloch–Srinivas non-decomposition of the diagonal), optimal transport & GMT (unconditional power-saving $W_p$ convergence for all $1 \le p \le \infty$, $\Sigma^0_3$-complete positive Minkowski dimension, and exact quadratic Hausdorff convergence of convex hulls), and Hodge theory & Griffiths' Abel–Jacobi map (pure $(r,r)$-rigidity below $\min(d_Y, N_D) \ge 19$ with $J^{d_Y - p} = 0$ vs. Mumford infinite-dimensionality, and total Abel–Jacobi blindness of $Y_{\mathrm{univ}}$ and $L \subset Y^N \times E^2$). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave4/README.md)
<!-- manin-r-equivalence-wave4-2026:end -->


<!-- manin-r-equivalence-wave3-2026:start -->
**Wave 3 — Four further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twelve self-checked informal crossover theorems connecting `EightManinClassTheorems` and `UniversalManinREquivalence` to analytic number theory & discrepancy (unconditional power-saving discrepancy and covering radius via David–Hirata-Kohno elliptic logarithms, prime-indexed equidistribution, uniform Möbius orthogonality / Sarnak's conjecture, and mod-$p$ $R$-class distribution with Dirichlet-series abscissae and Chebotarev $2$-torsion dichotomy), ergodic theory & measure rigidity (mixed pure-point + countably infinite Lebesgue Koopman spectrum on $E^2(\mathbb R)$, hyperbolic Bernoulli elements and Benoist–Quint algebraic measure rigidity on $B_0(\mathbb R) = E^8(\mathbb R)$, and a 3-level $\Pi^0_2 / \Sigma^0_3 / \Sigma^1_1$ ergodic complexity hierarchy), noncommutative algebraic geometry & Artinian deformations (Furstenberg–Heisenberg $C^*$-algebra $\mathcal A_T$ with exact $2$-torsion $K_1 \cong \mathbb Z^3 \oplus \mathbb Z/2\mathbb Z$, Artin–Van den Bergh twisted coordinate ring $B(E^2, \mathcal L, T)$ of maximal surface $\operatorname{GKdim} = 5$, and all-orders Artinian transverse jet $R$-rigidity), and moduli of stable maps $\overline{M}_{0,n}$ (total point-constrained descendant Gromov–Witten and virtual-class blindness vs. wild evaluation fibres, finite étale minimal-degree fibres with exact parity law, and unbounded logarithmic boundary depth with total obstruction to smoothing). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave3/README.md)
<!-- manin-r-equivalence-wave3-2026:end -->


<!-- manin-r-equivalence-wave2-2026:start -->
**Wave 2 — Eight further fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four additional self-checked informal crossover theorems connecting `EightManinClassTheorems`, `UniversalManinREquivalence`, `FourDimensionalPLSurfaces`, and `FourDimensionalEmbeddingConnectors` to geometric group theory & coarse geometry (exact asymptotic dimensions $1, 4, 5$, ends, Mihailova distortion), probability & Poisson boundaries (non-separable bounded harmonic functions, uniform transience, c.e.-complete hitting probabilities), model theory & Shelah classification ($\mathrm{SOP}+\mathrm{IP}+\mathrm{TP}_2$, exact 4-way classification of pseudofinite ultraproduct rings, intrinsic-maximality dichotomy), Kolmogorov complexity & Barzdins' law (immune random strings, Busy-Beaver domination), real algebraic geometry & Positivstellensatz (total semialgebraic inapproximability, uniform SOS degree lower bounds, $\Sigma^0_3$-completeness of semialgebraicity), unramified cohomology & Rost cycle modules (universal vanishing modulo constants, exact $\operatorname{Br}(Y_K) \cong \operatorname{Br}(C_K^N)$), infinite games & determinacy ($\mathbf{\Delta}^0_3$ over $\mathbb C$ vs. $\mathsf{PD}$ over $\mathbb R, \mathbb Q_p$, EF games), and 4D PL 2-complex / surface extensions (exact PL-disk vs. $R$-chain/stable-map degree bridge, genus-$0$/$1$ vs. rank-$1$/$2$ unipotent alignment, linear height-to-triangulation lower bound). Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceWave2/README.md)
<!-- manin-r-equivalence-wave2-2026:end -->


<!-- manin-r-equivalence-eight-fields-2026:start -->
**Eight new fields for the Manin $R$-equivalence project (`2612.00539v1`).** Twenty-four self-checked informal crossover theorems connecting `EightManinClassTheorems` and `UniversalManinREquivalence` to symplectic/pseudo-holomorphic curve geometry, algebraic & arithmetic dynamics (Dynamical Mordell–Lang and Anosov orbits), descriptive set theory & Borel equivalence relations ($K_\sigma$, $E_0$, non-hyperfinity, $\mathbf{\Delta}^0_3$ vs. $\mathbf{\Sigma}^1_n$), groupoid $C^*$-algebras & buffered Ritz guarantees, computational canonization & Néron–Tate height thresholds, non-Archimedean Berkovich geometry & multi-cover rotor-routing, calibrated minimal $2$-spheres & Dirichlet energy thresholds, and Morel–Voevodsky $\mathbb A^1$-homotopy / birational motives. Purely mathematical (no Lean, no computation), with killed candidates recorded in each chapter. [Index and proofs](ManinREquivalenceEightFields/README.md)
<!-- manin-r-equivalence-eight-fields-2026:end -->


<!-- grammar-canonization-monoid-crossovers-2026:start -->
**Grammar-compressed canonization, two-generated nil monoids, and sharp moment thresholds.** Four crossover theorems uniting straight-line grammar distinct-substring bounds with fixed-padding logspace canonization, bounded-index nil monoids ($x^7 = 0$), randomized moment thresholds, and honest $\mathsf{TFNP}$ invariants: polynomially balanced classes separating unconditional logspace explicit canonization from degree-$k$ (in particular nonexpanding) grammar-compressed canonization, two-generated $x^7 = 0$ clock-coded nil monoids with hard grammar-compressed canonization ($\mathsf{P} = \mathsf{NP}$ and $\mathsf{P} = \mathsf{UP}$), preservation of the sharp $\alpha = r$ randomized moment threshold and $\mathsf{NP} = \mathsf{coNP}$ parity-support collapse under grammar compression, and $\mathsf{TFNP}$ equivalence for honest grammar-compressed invariants. Written informal proofs (self-checked) with standalone Lean 4.33.0 verification of the substring bound and its stride-$8$ clock-code generalization. [Proofs and scope](GrammarCanonizationMonoidCrossovers/README.md)
<!-- grammar-canonization-monoid-crossovers-2026:end -->


<!-- derivation-strength-transporter-crossovers-2026:start -->
**Negative-derivation rigidity, border partition rank, and SL-transporter counts.** Four crossover theorems uniting weighted Artinian negative derivations, split Pfaffian / centroid-norm-line SL-TI reductions, and singular-locus border strength bounds: exact SL-transporter counts for scalar-rigid alternating tensors and the wedge tensor, exact border partition rank with forced parameter-cut profile for all split Pfaffian pencils, an explicit constant-Pfaffian flat family with a maximal 1-to-n negative-derivation jump (and sharp n = 2 obstruction), and centroid field-block additivity with characteristic-two rank collapse at unbounded centroid rank. Written informal proofs (self-checked) with standalone Lean 4.33.0 verification of six core identities. [Proofs and scope](DerivationStrengthTransporterCrossovers/README.md)
<!-- derivation-strength-transporter-crossovers-2026:end -->


<!-- unsolved-science-crossovers-ii-2026:start -->
**Eighteen further Unsolved Science crossovers.** Full bridge ideals and blockwise tensor network equations, finite tensor bootstrap, exact affine-net measurement compatibility, matching and signed spectra, and exact unlinked regression. Written proofs with exact replays and a Lean-audited regression lemma. [Proofs and scope](UnsolvedScienceCrossoversII/README.md)
<!-- unsolved-science-crossovers-ii-2026:end -->


<!-- unsolved-science-crossovers-2026:start -->
**Eight Unsolved Science crossovers.** Written proofs on inequivalent matrix multiplication schemes, exact quantum-code distances, weighted Aztec Smith forms, optimal star mixing, and split-quadric sheaf moduli. The packet includes exact replay inputs and states the verification scope of each theorem. [Proofs and scope](UnsolvedScienceCrossovers/README.md)
<!-- unsolved-science-crossovers-2026:end -->


<!-- symplectic-statistical-rigidity:start -->
**Statistical tests for symplectic rigidity.** An answer to Dinov Problem 4.11 with an optimal three-probe capacity test, global Gaussian affine rigidity, and exact tomographic identification criteria. The package also proves an impossibility theorem for Problem 3.19. Written proofs with independent Lean checks of three supporting identities. [Proofs and scope](SymplecticStatisticalRigidity/README.md)
<!-- symplectic-statistical-rigidity:end -->


<!-- buffered-ritz-guarantees:start -->
**Simons Problem 3.4: sharp buffered Ritz-value guarantees.** Sharp arbitrary-buffer rates for defective and reducing targets, exact unitary-attained peripheral disk radii, and a quadratic-versus-linear criterion for boundary eigenvalues. Written spectral proofs with three independent Lean checks of supporting identities. [Proofs and scope](BufferedRitzGuarantees/README.md)
<!-- buffered-ritz-guarantees:end -->


<!-- four-dimensional-pl-surfaces:start -->
**Integral rank completion and PL surfaces in four dimensions.** Fixed-obstacle disk extension is undecidable with nonrecursive subdivision complexity. Ordinary pinned blocks admit an exact network-balance criterion, and free class-two nilpotent complements admit an exact minimum-genus algorithm by alternating rank completion. [Proofs and scope](FourDimensionalPLSurfaces/README.md)
<!-- four-dimensional-pl-surfaces:end -->


<!-- four-dimensional-embedding-connectors:start -->
**Arithmetic and connectors for PL two-complexes in four dimensions.** A genus-two cap gives a local Heisenberg complement and exact period-sum surfaces. The resulting connector-relaxed decision problem is recursively enumerable complete. Ordinary PL embedding still requires simultaneous disjoint attachments. [Proofs and scope](FourDimensionalEmbeddingConnectors/README.md)
<!-- four-dimensional-embedding-connectors:end -->


<!-- four-dimensional-complex-embeddings:start -->
**PL embedding of two-complexes in four dimensions.** Exact reduction to three triangles per edge, chordal graph classification, forest gluing, and embedded multiplication at a forced odd linking scale. Written proofs with two independently Lean-checked arithmetic lemmas. [Proofs and scope](FourDimensionalComplexEmbeddings/README.md)
<!-- four-dimensional-complex-embeddings:end -->


<!-- one-value-integral-pairings:start -->
**One prescribed value of an integral pairing.** Scalar rank gives P, NP-completeness, and computably enumerable completeness at ranks at most one, two, and at least three. For two simultaneous outputs, normal rank at least nine suffices for computably enumerable completeness. Written proofs, exact controls, and four Lean-checked arithmetic lemmas. [Proofs and scope](OneValueIntegralPairings/README.md)
<!-- one-value-integral-pairings:end -->


<!-- top-ten-proof-crossovers:start -->
**Crossovers from the MathProofs top ten.** Undecidability with six fixed nonunit lattice-area measurements, fixed-dimensional Hamiltonian identifiability, polynomial exact recognition of saturated tensor networks, and sharp phase-learning bounds. Written proofs with exact replays and independently Lean-checked Hamiltonian arithmetic. [Proofs and scope](TopTenProofCrossovers/README.md)
<!-- top-ten-proof-crossovers:end -->


<!-- rank-two-completion-fallout:start -->
**Fallout of integer rank-two completion.** Sharp lattice-area, skew and anchored PSD complexity thresholds, integer factoring through a local-solvable four-by-three mask, exact chromatic rank profiles, and constant gaps for quantized training. Eleven written proofs with exact replays and Lean-audited arithmetic components. [Proofs and scope](RankTwoCompletionFallout/README.md)
<!-- rank-two-completion-fallout:end -->


<!-- manin-ai-frontiers:start -->
**Exact frontiers in integer completion, attention, convolution and steering.** Rank-two integer entry completion is NP-complete, so rank three is the first undecidable budget. Scalar softmax attention has a sharp finite-token rank law, with an exact leading constant for zero-logit causal masks. The eight-output binary three-tap tile takes exactly 15 products. Finite chained steering admits sharp parallel horizons and sequential ball-volume bounds. Written proofs, exact replays and Lean-audited arithmetic. [Proofs and scope](ManinAIFrontiers/README.md)
<!-- manin-ai-frontiers:end -->


<!-- manin-ai-quantitative:start -->
**Quantitative bilinear results for AI and robotics.** Finite-field softmax attention has sharp head-width and value-memory extrema. A six-output, three-tap convolution has an exact product count over every finite commutative ring. One fixed integer completion mask realizes rank 3 versus 4 and dimension-three training loss 0 versus 1 with two supplied rational witnesses. Modular chained-form robots admit exact shortest steering and growth polynomials. Written proofs, exact replays, and Lean-checked arithmetic components. [Proofs and scope](ManinAIQuantitative/README.md)
<!-- manin-ai-quantitative:end -->


<!-- evolution-algebra-conjecture-8-lean:start -->
- **[Perfect evolution algebra counts over finite fields](HigherOrderMeasurementsAndAlgebra/PerfectEvolutionAlgebrasPORC.lean)** — Single-file Lean proof of Conjecture 8 for every dimension and every finite field. For each dimension, the number of isomorphism classes is polynomial in the field size on each residue class. Checked with Lean 4.33.0 and independently replayed by the kernel.
<!-- evolution-algebra-conjecture-8-lean:end -->


<!-- dinov-problem-4-8-lean:start -->
- **[Spectral characterization of symplectic and antisymplectic maps](SymplecticSpectrumPreservers/DinovProblem48.lean)** — Single-file Lean formalization of Dinov Problem 4.8 using Mathlib, including the positive symplectic eigenvalues and the scaled characterization.
<!-- dinov-problem-4-8-lean:end -->


<!-- simons-215-steepest-descent-lean-2026:start -->
- **[Binary64 steepest-descent residual cycle](GrochowEightFourth/SimonsProblem215.lean)** — A single-file Lean formalization of the zero-initial-iterate example for Simons Workshop Problem 2.15, with attribution to an earlier related IEEE formalization.
<!-- simons-215-steepest-descent-lean-2026:end -->


<!-- cross-project-synthesis-2026:start -->
- **[Eleven cross-project theorems](CrossProjectSynthesis/README.md)** — Written proofs linking tensor isomorphism, finite-group counting, quantum measurements, graph limits, routing, and algebraic proof complexity. Includes an independently Lean-checked finite-algebra lifting lemma.
<!-- cross-project-synthesis-2026:end -->

<!-- maximal-minor-ordering-2026:start -->
- **[Prescribing the absolute order of maximal minors](MaximalMinorOrdering/README.md)** - Full classification and Lean proofs for the 2x4 realization and 2x5 obstruction.
<!-- maximal-minor-ordering-2026:end -->


<!-- turks-head-character-varieties-lean-2026:start -->
- **[Odd Turk's head character varieties in Lean](TurksHeadCharacterVarietiesLean/README.md)** - The complex character variety has dimension at least two for odd coprime parameters at least three.
<!-- turks-head-character-varieties-lean-2026:end -->


----------------------------------
INFORMAL PROOFS (not formalized yet)

<!-- further-hilbert-grochow:start -->
- [Further Hilbert-space crossovers in the Grochow portfolio](FurtherHilbertGrochow/README.md) — a common invariant lattice for every analytic germ, unitary equivalence of UHF generators, transitive tensor components, optimal partial-transpose measurements, and literal binary nilpotent-power observations. Written proofs with finite Lean identities.
<!-- further-hilbert-grochow:end -->

<!-- hilbert-grochow-crossovers:start -->
- [Hilbert-space crossovers in the Grochow portfolio](HilbertGrochowCrossovers/README.md) — tensor transitivity and optimal probes, fixed-spectrum complexity, nilpotent-power observations, and real arithmetic towers. Written proofs with Lean-checked finite identities.
<!-- hilbert-grochow-crossovers:end -->

<!-- matrix-multiplication-border-rank:start -->
- [Exact deletion tests for 3x3 matrix multiplication](MatrixMultiplicationBorderRank/README.md) prove that Smirnov's coordinate supports require twenty terms with arbitrary coefficients and repeated support patterns. The notes also give exact one-mode refit obstructions and a length-seventeen Borel-fixed classification. The unrestricted complex border rank remains open.
<!-- matrix-multiplication-border-rank:end -->

<!-- rank-three-separator-circuits:start -->
- [Rank-three determinantal circuits across separators](RankThreeSeparatorCircuits/README.md) gives exact separator rank and circuit formulas, a graph algorithm for fixed treewidth, sharp Hall circuit families, and a complete-anchor-stripe contraction to the tensor-product matroid. Written proofs with exact finite-field controls.
<!-- rank-three-separator-circuits:end -->

<!-- rational-tensor-formalization:start -->
- [Lean formalization of rational tensor isomorphism descent](RationalTensorFormalization/README.md) verifies the orbit equations, exact rational witness search, and finite Galois cocycle criterion. The general arithmetic decision theorem remains an informal input.
<!-- rational-tensor-formalization:end -->

<!-- chen-zhao-6-1-counterexample:start -->
* [Counterexample to equality of homogeneous strength and partition rank](StrengthPartitionRank/Counterexample/Counterexample.md) — Negative answer to Chen–Zhao Question 6.1. Over every field an explicit six-block multilinear form has homogeneous strength 3 and partition rank 4. The proof is written, with [Lean checks for the determinant identity](StrengthPartitionRank/Counterexample/DeterminantPfaffian.lean) and [the finite cut counts](StrengthPartitionRank/Counterexample/CutMasks.lean).
<!-- chen-zhao-6-1-counterexample:end -->


<!-- strength-two-four-block-quartics:start -->
* [Strength two for four-block and five-block forms](StrengthPartitionRank/StrengthTwoMultilinearForms.md) — AI-assisted algebraic proof that homogeneous strength and partition rank agree at strength at most two over every field for four and five blocks. Includes the all-order two-quadratic-factor case and formal one-parameter limits for quartics. [Lean checks for determinant identities](StrengthPartitionRank/DeterminantIdentities.lean).
<!-- strength-two-four-block-quartics:end -->


<!-- rational-tensor-transporters:start -->
- [Tensor isomorphism over number fields](RationalTensorTransporters/Results.md) follows from Sarkisyan's unconditional Galois cohomology algorithm. The companion notes give a finite arithmetic test and explicit rational tensors that are equivalent over every completion and inequivalent over the rationals. Informal arithmetic proofs, a Lean-checked descent lemma, and an exact example checker.
<!-- rational-tensor-transporters:end -->

<!-- memory-invariant-transfers:start -->
- **[Invariants from conditional responses](MemoryInvariantTransfers/README.md)** — Written proofs on prescribed-time ODE identifiability, sharp local inversion of entropic transport costs, admissible periods of three-move subtraction games, and quantum-walk mixing on paths. Includes an independently audited Lean lemma for the arithmetic gap.
<!-- memory-invariant-transfers:end -->

<!-- invariant-conjectures:start -->
- **[Recovering hidden structure from multiple observations](InvariantConjectures/README.md)** — Written proofs on exact physical quantum Markov reconstruction, higher-dimensional symmetry-aware persistence, infinitely many coprime square-free decimations, and irregular optical phase retrieval. Includes an independently audited Lean lemma for the quantum reconstruction invariant.
<!-- invariant-conjectures:end -->

<!-- open-problem-transfers:start -->
- **[Open-problem transfers](OpenProblemTransfers/README.md)** — Written proofs on identical-days temporal fair division, linear-time planar triangulation coloring, tropical trinomial testing, stellar inclination and surface recovery, and minimal line tensegrities. Includes an audited Lean lemma for the tropical testing set.
<!-- open-problem-transfers:end -->

<!-- frontier-proof-transfers:start -->
- **[Frontier proof transfers](FrontierProofTransfers/README.md)** — Written proofs on fixed-query word reconstruction, higher-order crystal packing, exact Voronoi distances, two-token reconfiguration, and stationary Markov inference. Includes an exact reconstruction check and a Lean audit of the geometric-sum identity.
<!-- frontier-proof-transfers:end -->

<!-- open-questions-across-fields:start -->
- **[Open questions across four fields](OpenQuestionsAcrossFields/README.md)** — Written proofs on deletion-channel entropy, sorted projections, locally flat-foldable origami, and generalized monocular calibration. Includes exact finite checkers and a Lean audit of the binary compression step.
<!-- open-questions-across-fields:end -->

<!-- unusual-proof-transfers:start -->
- **[Proof transfers into four applied domains](UnusualProofTransfers/README.md)** — Written proofs on modal tomography, closed queueing networks, passive one-port network identification, and unlabelled robot calibration. The included Lean audit verifies a supporting population bound.
<!-- unusual-proof-transfers:end -->

<!-- overall-proof-crossovers:start -->
- **[Overall proof crossovers](OverallProofCrossovers/README.md)** — Thirteen written theorems on exact arithmetic at geodesic boundaries, simultaneously prescribed rational point sets, border rank across permutation-supported polynomials, and dimension-free Hanner stability. Three supporting identities independently audited in Lean.
<!-- overall-proof-crossovers:end -->

<!-- constructive-git-slice-actions:start -->
- **[Constructive GIT for fixed-dimensional slice actions](ConstructiveGITSliceActions/README.md)** — Raw Laurent tensor degenerations for endpoint-closed targets, directed and projective separator circuits, raw IPS refutations, and symmetric Hermitian graph invariants. Thirteen written theorems with audited supporting identities.
<!-- constructive-git-slice-actions:end -->

<!-- finite-tensor-orbits-and-graph-families:start -->
- [Exact finite-field tensor orbits and graph recognition](FiniteTensorOrbitsAndGraphFamilies/README.md) - geometric exact orbit decisions and transporter charts, directional membership, full-group modular separating circuits and additional symmetry-characterized graph families. Written proofs with a Lean-checked weighted-rank identity.
<!-- finite-tensor-orbits-and-graph-families:end -->

<!-- grochow-directional-and-graph-closures:start -->
- [Geometric orbit algorithms and graph recognition](GrochowDirectionalAndGraphClosures/README.md) - uniform finite-field fixed-slice orbit closure, complex directional membership and separating invariants, and raw recognition for two symmetry-characterized graph families. Written proofs with Lean-checked supporting identities.
<!-- grochow-directional-and-graph-closures:end -->

<!-- fixed-slice-closure-crossovers:start -->
- [Consequences of deterministic fixed-slice orbit-closure intersection](FixedSliceClosureCrossovers/README.md) - fixed finite characteristic, quiver quotients and degeneration transfers, transporter charts, and arithmetic specialization. Written proofs with Lean-checked refinement lemmas.
<!-- fixed-slice-closure-crossovers:end -->

<!-- slice-map-agreement:start -->
- [Slice map recovery from partial agreement](SliceMapAgreement/README.md) - ordinary decision queries recover the full transporter on typical square sources given a logarithmic-rank approximation of the slice map. Written proof and Lean-checked scale uniqueness.
<!-- slice-map-agreement:end -->

<!-- average-signed-tensor-stabilizers:start -->
- [Determinant classes of random square tensors](AverageSignedTensorStabilizers/README.md) - one ordinary decision query and expected square-root enumeration on a density-one class of fixed-field cube sources, with polynomial-time marked-covector and normal-syndrome recovery. Written proofs and a Lean-checked second-moment lemma.
<!-- average-signed-tensor-stabilizers:end -->

<!-- fixed-slice-special-linear-ti:start -->
- [Exact fixed-slice special-linear tensor isomorphism](FixedSliceSpecialLinearTI/README.md) - deterministic polynomial bit-time exact orbit equality over the complex numbers for a fixed number of rectangular slices, including singular and nonclosed orbits. Written proof and two Lean-checked arithmetic lemmas.
<!-- fixed-slice-special-linear-ti:end -->

<!-- graph-and-group-symmetry-frontiers:start -->
- [Graph and group symmetry frontiers](GraphAndGroupSymmetryFrontiers/README.md) - prime-square multiplicity rigidity, polynomial epimorphism counting with bounded derived center, and new WL and generation regimes. Written proofs and a Lean-checked equal-fiber identity.
<!-- graph-and-group-symmetry-frontiers:end -->

<!-- tensor-isomorphism-frontiers:start -->
- [Tensor isomorphism and orbit-closure frontiers](TensorIsomorphismFrontiers/README.md) - a deterministic fixed-slice orbit-closure algorithm, real congruence certificates, and scoped dyadic and Frobenius reductions. Written proofs and a Lean-checked Gram identity.
<!-- tensor-isomorphism-frontiers:end -->

<!-- classical-tensor-open-questions:start -->
- [Classical tensor isomorphism and code equivalence](ClassicalTensorOpenQuestions/README.md) - rational real monomial code equivalence is GI-complete, finite unitary comparisons reduce across quadratic fields, and mixed or nonsymmetric forms admit explicit hardness and tractability conditions. Written proofs and a Lean-checked cycle identity.
<!-- classical-tensor-open-questions:end -->

<!-- tensor-path-product-signs:start -->
- [Tensor signs from radical products](TensorPathProductSigns/README.md) - exact polynomial sign algorithms for raw tensors with flag-shaped relations and a ternary multiplication class and a short quiver construction for arbitrary sign characters. Partial result with a written proof and a Lean-checked descent lemma.
<!-- tensor-path-product-signs:end -->

<!-- matching-evaluation-rank-loci:start -->
- [Determinant signs with an unknown label map](MatchingEvaluationAndRankLoci/README.md) — a Pfaffian measurement for the product of three signs, with polynomial algorithms for norm forms, low-rank label loci and recovered field subpencils.
<!-- matching-evaluation-rank-loci:end -->

<!-- scalar-ordered-transport-reduction:start -->
- [Reduction to scalar ordered endomorphisms](ScalarOrderedTransportReduction/README.md) — a polynomial triangular construction preserving all eight ternary transporter sign tests on concise pairs, with reduction of general inputs by support compression.
<!-- scalar-ordered-transport-reduction:end -->

<!-- radical-transport-signs:start -->
- [Determinant signs from the ordered radical](RadicalTransportSigns/README.md) — two computable vertex signs and an exact one-query ternary reduction on a recognizable class.
<!-- radical-transport-signs:end -->

<!-- matched-transport-rank-probes:start -->
- [Matched rank probes for determinant-constrained tensor transport](MatchedTransportRankProbes/README.md) — a polynomial-size covariant probe family with exact rank separation and a fixed target multiplicity algebra.
<!-- matched-transport-rank-probes:end -->

<!-- neutral-transport-compression:start -->
- [Two-sided compression of determinant-one transport](NeutralTransportCompression/README.md) — a full-profile algorithm for small neutral codimension, constructive rank tests on failed transvections, and an ordered-orbit dichotomy.
<!-- neutral-transport-compression:end -->

<!-- overlap-determinant-profiles:start -->
- [Gluing determinant profiles across overlapping label spaces](OverlapDeterminantProfiles/README.md) — one ordinary TI comparison for small effective block dimensions, and an oracle-free algorithm at bounded boundary dimension.
<!-- overlap-determinant-profiles:end -->

<!-- frobenius-pencil-flags:start -->
- [Determinant-one tensor isomorphism from Frobenius orbits of pencil factors](FrobeniusPencilFlags/README.md) — a deterministic ordinary-TI reduction for square pencils with a bounded quotient dimension at each step of a rational filtration.
<!-- frobenius-pencil-flags:end -->

<!-- frobenius-transport-weights:start -->
- [Frobenius weights of determinant-constrained transporters](FrobeniusTransportWeights/README.md) — a geometric cover, exact composition laws, single-extension descent, and an unbounded norm-versus-absolute orientation gap.
<!-- frobenius-transport-weights:end -->

<!-- worst-case-special-linear-tensor-iso:start -->
- [Worst-case special-linear tensor isomorphism over finite fields](WorstCaseSpecialLinearTensorIso/README.md) — exact reductions on Koszul and centroid families, prime-degree descent, and sharp Ã©tale extension-profile results.
<!-- worst-case-special-linear-tensor-iso:end -->

<!-- average-special-linear-tensor-iso:start -->
- [Average-case special-linear tensor isomorphism](AverageSpecialLinearTensorIso/README.md) — a one-query square-tensor result over large fields, a fixed-field square-root algorithm, and polynomial-time recovery for logarithmic third dimension.
<!-- average-special-linear-tensor-iso:end -->

<!-- grochow-lattice-top-ten:start -->
- [Four Grochow crossovers from lattice-proof methods](GrochowLatticeTopTen/README.md) — written proofs of almost-all symplectic tensor isomorphism, arithmetic tensor orbit tests, three-slice quiver orbit closures, and Polynomial Calculus bounds for matrix pencils.
<!-- grochow-lattice-top-ten:end -->

<!-- lattice-proof-transfers:start -->
- [Lattice-proof transfers into the MathProof portfolio](LatticeProofTransfers/README.md) — written results on tensor stabilizers, quiver representation schemes, smooth integral extension and exact rank-two completion counting, with Lean checks of selected identities.
<!-- lattice-proof-transfers:end -->

<!-- mo-314229-oblong-partial:start -->
- [Tiling squares with oblongs (MO 314229) — partial construction](OblongTilingsMO314229/README.md). Two disjoint square tilings use 17 of the first 38 oblongs. The other 21 oblongs remain to be tiled. Also gives a scalable family of single-square tilings. Informal proofs with a Python checker.
<!-- mo-314229-oblong-partial:end -->

<!-- manin-lens-fallout:start -->
- [Twelve consequences of the Manin–Lens extension program](ManinLensFallout/README.md). Bundle isomorphism and twistor lifting, mapping-space algorithms, equivariant and manifold complexity, and exact robustness on fixed domains. Written proofs and a primary-literature comparison.
<!-- manin-lens-fallout:end -->

<!-- manin-practical-tools:start -->
- [Practical tools from the Manin extension project](ManinPracticalTools/README.md). Offline calibration, rotary fixture planning, and scan-orientation audits with exact calculations, examples, and software tests. Written proofs specify the guarantees and model assumptions.
<!-- manin-practical-tools:end -->

<!-- manin-extension-reach:start -->
- [Extensions of the first-unstable classification](ManinExtensionReach/README.md). Polynomial-time exceptional-sphere extension and odd-sphere homotopy, robust polynomial and shallow ReLU systems on a fixed cube, and equivariant index hardness with point-cloud and fixed-start planning applications. Written proofs with five independently audited Lean companion lemmas.
<!-- manin-extension-reach:end -->

<!-- manin-extension-complexity:start -->
- [Manin's extension complexity](ManinExtensionComplexity/README.md). A first-unstable trichotomy, independently prescribed dimension thresholds, an exact cup-power classification, and computable congruence tables. Written proofs and seven independently audited Lean companion lemmas.
<!-- manin-extension-complexity:end -->

<!-- manin-extension-program:start -->
- [Manin extension and mapping-space program](ManinExtensionProgram/README.md). Finite congruence certificates below the first rational obstruction, fixed smooth boundary hardness, a sharp six-dimensional threshold for marked sphere retractions, and effective bounded Lipschitz windows. Written proofs with seven independently audited Lean companion lemmas.
<!-- manin-extension-program:end -->

<!-- portfolio-top-ten-audit:start -->
[Top-ten proof audit and Lean certificates](PortfolioTopTenAudit/README.md) summarizes the November 30 audit, proof repairs and standard-axiom certificates.
<!-- portfolio-top-ten-audit:end -->

<!-- manin-ten-audited-2026:start -->
- [Ten results for Fedor Manin, with proof audits](ManinTenAudited/README.md) — Ranked statements on extension, Morse complexity, free-loop persistence, mapping degrees and local homotopy tests.
<!-- manin-ten-audited-2026:end -->


<!-- designolle-lean-certification:start -->
[Lean proof checks and verification status](DesignolleExtensions/LeanCertification/README.md) for the spectral converse, optimal parent and Bell certification.
<!-- designolle-lean-certification:end -->

<!-- manin-research-four-directions-2026:start -->
- [Four directions in Fedor Manin's research](ManinResearchFourDirections/README.md) — Twelve written results on Morse and CW complexity, fixed-target Hopf and Whitehead factorization, prime completions, finite Postnikov tests, and persistence. Includes the four-dimensional CW case and compact-dual-invisible Morse classes, with a Lean-checked supporting identity.
<!-- manin-research-four-directions-2026:end -->


<!-- designolle-extensions:start -->
### Higher-order unbiased measurements and sharp compatibility regions

[Proof package](DesignolleExtensions/README.md) — all-order spectral–algebraic equivalence, Bell certification, Hadamard completions and deformations, and exact incompatibility regions. Includes written proofs awaiting full Lean formalization and the earlier independently replayable sharp four-outcome triple certificate.
<!-- designolle-extensions:end -->

<!-- grochow-further-pure-crossovers:start -->
- [Further pure mathematical crossovers in the Grochow portfolio](GrochowFurtherPureCrossovers/README.md) — ten written results on Adams reconstruction, Pfaffian rigidity, determinant-one stabilization and nonmaximal integral genera.
<!-- grochow-further-pure-crossovers:end -->

<!-- grochow-pure-crossovers:start -->
- [Pure mathematical crossovers in the Grochow portfolio](GrochowPureCrossovers/README.md) — eleven written results on representation rings, epimorphisms, integral genera, determinant orientation and lattice contact spectra.
<!-- grochow-pure-crossovers:end -->

<!-- grochow-restricted-lattice-transfers:start -->
- [Eleven Grochow transfers from restricted lattice algorithms](GrochowRestrictedLatticeTransfers/README.md) — conditional proofs for norm-one frames, short shells, glue codes, cyclotomic module transporters and group reconstruction.
<!-- grochow-restricted-lattice-transfers:end -->

<!-- grochow-lattice-fallout:start -->
- [Eight Grochow consequences of a quasipolynomial quantum lattice algorithm](GrochowLatticeFallout/README.md) — conditional transfers to tensors, codes, central quotients, stabilizer codes and Lie algebras, with a Lean slice-congruence companion.
<!-- grochow-lattice-fallout:end -->

<!-- lattice-break-consequences:start -->
- [Consequences of a quantum break of lattice encryption](LatticeBreakConsequences/README.md) — twelve scoped implications for worst-case lattice geometry, Delone witnesses, quantum tests and commuting networks. Written proofs with an audited scalar companion.
<!-- lattice-break-consequences:end -->

<!-- lattice-predictor-consequences:start -->
- [Eight consequences of a quantum predictor for Regev encryption](LatticePredictorConsequences/README.md) — worst-case lattice algorithms, Delone certificates, a conditional test of quantumness and a commuting tensor-network encoding. Eight written proofs with a Lean arithmetic companion.
<!-- lattice-predictor-consequences:end -->

<!-- grochow-additional-answers:start -->
- [Eight additional answers in the Grochow literature](GrochowAdditionalAnswers/README.md) — Polynomial-time cylinders and cardinal arithmetic, counterexamples and resolutions for pseudo-ASLs, and group isomorphism with explicitly listed radical automorphisms. Informal proofs.
<!-- grochow-additional-answers:end -->

<!-- grochow-further-closures:start -->
- [Eight further answers to published Grochow questions](GrochowFurtherClosures/README.md) — Determinant-equivalence complexity, Golay graph multiplicities, and polynomial-time cardinality and choice. Includes exact transversal hardness criteria, a cycle-cover polytope projection, and randomized finite-ring unit generation. Informal proofs.
<!-- grochow-further-closures:end -->

<!-- grochow-further-questions:start -->
- [Further answers to questions in the Grochow literature](GrochowFurtherQuestions/README.md) — Cartan separation, integral simplex decompositions, proof-degree tradeoffs, rational and noncommutative IPS, monotone VNP, coprime group extensions, and graph separating modules. Informal proofs.
<!-- grochow-further-questions:end -->

<!-- grochow-66-fallout:start -->
- [Ten consequences of Grochow’s Question 6.6](Grochow66Fallout/README.md) — principal finite-field counterexamples, scalar-extension profiles, Geometric IPS, projective and invariant ideals, and circuit-degree spectra. Informal proofs.
<!-- grochow-66-fallout:end -->

<!-- grochow-question-proofs:start -->
- [Proofs and scoped answers to Grochow questions](GrochowQuestionProofs/README.md) — finite-field IPS descent, circuit degrees of smooth prime ideals, Geometric IPS and Tseitin, split subset sum, group pebble games, and graph invariants. Informal proofs with exact scopes and sources.
<!-- grochow-question-proofs:end -->

<!-- sl-tensor-frontier:start -->
The [finite-field proof](SLTensorFrontier/FiniteFields.md) recovers all three transporter determinants with adaptive ordinary tensor isomorphism queries in time singly exponential in the smallest mode dimension for each fixed field. The [rational algebra proof](SLTensorFrontier/RationalAlgebras.md) gives deterministic many-one reductions for isotopes of products of central simple rational algebras and for products of normal number fields. Both manuscripts are informal.
<!-- sl-tensor-frontier:end -->

<!-- grochow-dedekind-transfers:start -->
The [determinant and norm results](GrochowDedekindTransfers/DeterminantTransporters.md) give a rational special-linear-to-ordinary tensor reduction for cyclic étale multiplication isotopes and explicit local-global counterexamples. The [unmarked Frobenius tests](GrochowDedekindTransfers/UnmarkedPrimeTests.md) give effective arithmetic-equivalence and isomorphism criteria under Axiom's stated literature inputs. The determinant elimination lemma passed Lean and a transitive axiom audit.
<!-- grochow-dedekind-transfers:end -->

<!-- axiom-erh-consequences:start -->
The [Dedekind ERH dependency audit](AxiomERHConsequences/Literature.md) identifies 1,263 published exact-rank certificates whose analytic hypothesis is supplied by the announced totally real theorem. The [integral matrix walks](AxiomERHConsequences/PrimeIndexWalks.md), [tensor isomorphism protocols](AxiomERHConsequences/FrobeniusTensorPromises.md), [marked prime tests](AxiomERHConsequences/MarkedFieldPrimeTest.md) and [optimal Frobenius tests](AxiomERHConsequences/OptimalPrimeTests.md) have written proofs with their external inputs stated. The ordered-set and orientation-character lemmas have independent Lean audits.
<!-- axiom-erh-consequences:end -->

<!-- sierksma-sphere:start -->
- [Sierksma's conjecture and Tverberg partitions on a sphere](SierksmaSphere/README.md) gives an informal exact lifting formula reducing the conjecture to ordinary convex hulls of inscribed configurations in higher dimension. The universal lower bound remains open.
<!-- sierksma-sphere:end -->

<!-- gluck-handlebody:start -->
- [Gluck surgery in a four-dimensional handlebody](GluckHandlebody/README.md) gives an informal relative surgery formula and an even-parity sufficient condition. The general Gluck twist problem remains open.
<!-- gluck-handlebody:end -->

<!-- serre-cyclic-reduction:start -->
- [Large torsion obstructions to cyclic reduction](SerreCyclicReduction/README.md) gives an informal unconditional large-torsion bound for a fixed non-CM elliptic curve and a sufficient 5/6 zero-free criterion for the exact cyclic reduction density. The general unconditional density remains open.
<!-- serre-cyclic-reduction:end -->

<!-- markus-affine-fibrations:start -->
- [Parallel volume and completeness under affine fibrations](MarkusAffineFibrations/README.md) gives informal proofs of parallel volume descent, completeness for affine fibrations with complete factors, and completeness for globally semialgebraic developing maps. The general Markus conjecture remains open.
<!-- markus-affine-fibrations:end -->

<!-- four-three-piercing:start -->
- [Three-point piercing in the plane](FourThreePiercing/README.md) gives informal proofs of the sharp bound for six through nine sets and a separator criterion for arbitrary finite families. The general (4,3) problem remains open.
<!-- four-three-piercing:end -->

<!-- dyadic-polygon-perimeter:start -->
- [Perimeter of small polygons of power-of-two order](DyadicPolygonPerimeter/README.md) gives informal proofs of saturation for dyadic orders at least 32, a superpolynomial perimeter-gap bound, and a relative-error formula over signs. The exact general maximum remains open.
<!-- dyadic-polygon-perimeter:end -->

<!-- even-polygon-area-value:start -->
- [Area of the largest small even polygon](EvenPolygonArea/README.md) derives an exact area formula and quantitative upper bounds from the finite-order preprint by Dawid Trela. Informal proof.
<!-- even-polygon-area-value:end -->

<!-- finite-field-linear-tensor-pc:start -->
- [Finite-field tensor isomorphism in Polynomial Calculus](FiniteFieldTensorPC/README.md) gives linear degree for almost every source against all targets, a quadratic-extension equivalence for the worst case, and linear bounds for matrix algebras over primary principal rings. The universal bound is open.
<!-- finite-field-linear-tensor-pc:end -->

<!-- minimal-border-rank-pc:start -->
- [Polynomial Calculus at minimal tensor border rank](MinimalBorderRankPC/README.md) — an informal equivalence for the general linear-degree conjecture and linear upper bounds on structured classes.
<!-- minimal-border-rank-pc:end -->

- **[Unbounded generating degree of ideal intersections](UnboundedIdealIntersections/README.md)** - A uniform written counterexample over every field with input generators of degree at most two.
- **[Sharp recurrences for bracelet characteristic polynomials](BraceletGraphRecurrences/README.md)** - A written proof of the rank-sensitive recurrence bound and an extremal family.

<!-- hypothetical-p-bqp-crossovers:start -->
- [Consequences of hypothetical P = BQP](HypotheticalPBQPCrossovers/README.md) — tensor extension spectra, rational equilibrium search, and circuit-specified entanglement.
<!-- hypothetical-p-bqp-crossovers:end -->

<!-- hypothetical-p-bqp-top-thirty:start -->
- [Hypothetical P = BQP across the top-thirty results](HypotheticalPBQPTopThirty/README.md). A follow-up to the earlier P = BQP package, keeping P = BQP for languages, its promise version and classical sampling apart. The hypothesis barely moves the portfolio: exact versions are C=P-type, normalised 1/poly versions collapse under the promise version, and operator-norm versions are QMA-type and survive. Results: an elementary reduction showing that counting homomorphisms from closed 3-manifold groups into nonabelian class-2 groups is #P-hard already on torsion-free homology, with an exact 8-state Potts identity for D8 that gives #BIS-hardness of approximation (headline known from Galindo); rational semisimple tensor isomorphism has polynomial decision while its search is the open explicit isomorphism problem; a DQC1 / coQMA / C=P precision ladder for certifying unbiased measurements; quantum invisibility of GCT padded-permanent windows; LU-equivalence of circuit states across access models; and the explicit constant and maximisers of the two-row plethysm maximum (known in substance from Melczer–Panova–Pemantle). Two items independently audited; the others are written proofs, not independently audited.
<!-- hypothetical-p-bqp-top-thirty:end -->

<!-- binary-quadratics-brauer-manin:start -->
- [What stays hard if P = BQP: binary quadratics and the Brauer–Manin obstruction](BinaryQuadraticsAndBrauerManinHardness/README.md). P = BQP would erase the arithmetic layer of these problems (factoring, class groups, local data), but an NP-complete combinatorial layer of sign and local-point choices remains, unconditionally. Deciding n = x² + 9^k y² is NP-complete under Las Vegas reductions, even given the factorisation of n. This answers Adleman–McCurley 1994 O33b and Adleman–Manders 1978 item (j), by transposing the 1978 Adleman–Manders proof of the split case to Q(i). The reduction is deterministic under PromiseBPP = PromiseP, and counting representations is #P-hard. Pell-type x² − dy² = m with d not a square is NP-complete assuming GRH for Q(√2). Brauer–Manin nonemptiness for conic bundles y² − az² = f(t) over Q is NP-complete, while bounded degree and local solvability are in P under P = BQP, and the test is FPT in the Brauer rank. Under Schinzel's Hypothesis H, existence of rational points on these surfaces is NP-complete. A transfer to hyperelliptic curves makes the intersection step of Creutz–Srivastava's algorithm NP-complete (assuming GRH). The binary-quadratic theorem is independently audited twice and the conic-bundle theorem once (a second audit was stopped part-way), with corrections applied; the Pell-type result is audited once; the curve transfer is not yet audited.
<!-- binary-quadratics-brauer-manin:end -->

<!-- pbqp-survivors-quantum-algebraic:start -->
- [What survives P = BQP in quantum dynamics and algebra](PBQPSurvivorsQuantumAndAlgebraic/README.md). Quadratic bosonic dynamics is governed by transient growth rather than spectral stability, with metastable chains at Krein collisions reaching PP; positive tensor networks at 2-norm precision are BPP-complete (known in substance from Stroeks–Helsen–Terhal); quantum sampling advantage forces one-way puzzles under PromiseBPP = PromiseBQP; and minimum generating sets of matrix groups are in FP under P = BQP. The main bosonic results are independently audited once; the rest are written proofs, not independently audited.
<!-- pbqp-survivors-quantum-algebraic:end -->

<!-- eccc-crossovers-20261128:start -->
- [ECCC crossovers with the MathProof top 30](ECCC2026Crossovers/README.md) presents ten written theorems from the October–November 2026 reports, including exact determinant border partition rank, an abundance of optimal binary three-query locally correctable codes, and approximate binary rank-two completion with exact pins. Includes source attribution, proof scopes and provisional portfolio placements.
<!-- eccc-crossovers-20261128:end -->

- **[Prime-power congruences for Lucas V sequences](LucasPrimePowers/README.md)** - Deductive Lean proof of Ross, Shen and Cai, Corollary 2.4(c).
- [Matching products, adaptive walk memory, and IPS minimization](BooleanArithmeticTransfer4/README.md) — Exact noncrossing-block compilation, reusable walk markers, adaptive matching decompositions, and proof minimization hardness.
- [Exact symbolic compilers for Hamiltonian cycles and minimum IPS proofs](BooleanArithmeticTransfer3/README.md) — Edge-additive determinant filters, rooted walk compilers, and exact gate minimization for parity refutations.

<!-- uniform-stacked-matrix-rank-2026:start -->
- **[Exact rank criterion for stacked matrix products](StackedMatrixRank/README.md)** - Informal proof of the necessary and sufficient condition uniform over full-spark matrices over infinite fields.
<!-- uniform-stacked-matrix-rank-2026:end -->

<!-- rooted-graphon-and-jacobi-lean-2026:start -->
- **[Cut continuity of two-root homomorphism densities](RootedGraphonCut/README.md)** - Lean proof of the signed rectangular cut estimate.
- **[Elementary proof of the A372394 Jacobi determinant theorem](JacobiSymbolDeterminants/README.md)** - Lean proof of both clauses using the Dickson polynomial identity.
<!-- rooted-graphon-and-jacobi-lean-2026:end -->

<!-- paired-matching-induction-2026:start -->
- **[Sharp diagonal completion over every field](PairedMatchingInduction/README.md)** - Lean-checked universal bound and exact worst-case examples at every feasible cut rank.
<!-- paired-matching-induction-2026:end -->

<!-- bipartite-mixed-splits-2026:start -->
- **[Bipartition-preserving rank splits](BipartiteMixedSplits/README.md)** - Checked base-field correction, split preserving the bipartition, and the bound transferring a paired decomposition to a diagonal certificate.
<!-- bipartite-mixed-splits-2026:end -->

<!-- rooted-graphon-uniform-2026:start -->
- **[Uniform oscillation of rooted graph densities](RootedGraphonUniform/README.md)** - Exact local cut-to-\(L^\infty\) oscillation via root profiles. Informal proof.
<!-- rooted-graphon-uniform-2026:end -->

<!-- rooted-graphon-local-limits-2026:start -->
- **[Local limits of rooted graph densities](RootedGraphonLimits/README.md)** - Continuity at each base graphon, exact local oscillation, and a joint conditional limit law for decorated rooted patterns.
<!-- rooted-graphon-local-limits-2026:end -->

<!-- mixed-alternating-odd-blocks-2026:start -->
- **[Mixed alternating matrices and odd blocks](MixedAlternatingAndOddBlocks/README.md)** - Lean proofs of the determinant criterion, odd-block rank theorem, paired-matching rank, and rank-preserving completion of series cliques.
<!-- mixed-alternating-odd-blocks-2026:end -->

<!-- graph-counting-rooted-and-edge-2026:start -->
- **[Two graph-counting proofs](GraphCounting/README.md)** - Sharp cut-norm continuity for rooted graphon densities and an edge-coloring recurrence over matchings.
<!-- graph-counting-rooted-and-edge-2026:end -->

<!-- commuting-distance-base-change-2026:start -->
- **[Commuting distance and polynomial factorization](CommutingDistance/README.md)** - Exact distance under field extension, a local–global counterexample, and the components of the scheme of intermediate matrices.
<!-- commuting-distance-base-change-2026:end -->

<!-- adjacency-spectrum-2026:start -->
- **[Three adjacency-spectrum constructions](AdjacencySpectrum/README.md)** - Spectrum-preserving regularization, Laplacian separation after cospectral switching, and an exact outgoing walk-count criterion.
<!-- adjacency-spectrum-2026:end -->

<!-- marked-edges-and-denominator-density-2026:start -->
- **[Marked-edge reconstruction, diagonal completion, and denominator density](MarkedEdgesAndDenominatorDensity/README.md)** - Reconstruction from a near-spanning tree, alternating-rank formalization, and a density disproof for OEIS A097324.
<!-- marked-edges-and-denominator-density-2026:end -->

<!-- diagonal-sharpness-and-tutte-interpolation-2026:start -->
- **[Diagonal completion and Tutte interpolation](DiagonalCompletionAndTutteInterpolation/README.md)** - Lean-checked sharp examples and certificate implication, plus interpolation and shifted-root proofs.
<!-- diagonal-sharpness-and-tutte-interpolation-2026:end -->

<!-- disjoint-minors-walk-counts-and-affine-descent-2026:start -->
- **[Disjoint minors, adjacency powers, and affine descent](DisjointMinorsWalkCountsAndAffineDescent/README.md)** - Three complete proofs answering MathOverflow questions in linear algebra, graph theory, and field theory.
<!-- disjoint-minors-walk-counts-and-affine-descent-2026:end -->

<!-- staircase-and-cross-polytope-2026:start -->
- **[Staircase determinants and cross-polytope colorings](StaircaseAndCrossPolytope/README.md)** - An exterior-algebra proof of Byun’s identity and coefficient formulas that correct the OEIS sign.
<!-- staircase-and-cross-polytope-2026:end -->

<!-- minor-orders-and-staircase-2026:start -->
- **[Absolute minor orderings and a staircase determinant identity](AllMinorOrdersAndStaircase/README.md)** - Includes the full classification and four kernel-checked Lean files.
<!-- minor-orders-and-staircase-2026:end -->

<!-- braid-and-determinant-proofs-2026:start -->
- **[Braid lifts and determinant identities](BraidAndDeterminantProofs/README.md)** - Includes two kernel-checked Lean results and full proofs of the remaining identities.
<!-- braid-and-determinant-proofs-2026:end -->

<!-- schatten-prefix-ordering-lean-20261128:start -->
- [Full Schatten prefix-ordering theorem in Lean](SchattenPrefixOrderingLean/README.md) — One ordering for all prefixes and every real p at least one on arbitrary complex Hilbert spaces.
<!-- schatten-prefix-ordering-lean-20261128:end -->

<!-- open-problem-answers-lean-november28-2026:start -->
- [Lean proofs for the November 28 open-problem answers](OpenProblemAnswersLeanNovember28/README.md) — Standalone Lean proofs for Gerling, graph-polynomial exponents, Chen’s counterexample, signed Laplacians, positive moments and Schatten prefixes at p = 4.
<!-- open-problem-answers-lean-november28-2026:end -->

<!-- further-open-problem-answers-november28-2026:start -->
- [Seven open-problem answers in graph polynomials, permanents and analysis](FurtherOpenProblemAnswersNovember28/README.md) — Graph-polynomial exponents, Gerling’s converse, Chen’s congruences, signed Laplacians, inverse moments and sharp Schatten prefixes.
<!-- further-open-problem-answers-november28-2026:end -->

<!-- open-problem-answers-november28-2026:start -->
- [Ising, Turk’s head knots, and two earlier open questions](OpenProblemAnswersNovember28/README.md) — Ising matchings modulo four, Turk’s head character varieties, the signed 3-Engel pentagon, and Simay’s composition identity.
<!-- open-problem-answers-november28-2026:end -->

<!-- named-research-targets-20261128:start -->
- [Named research targets](NamedResearchTargets/README.md) — answers in low-dimensional topology, quantum measurements, probability, bideterminant straightening and plethysm.
<!-- named-research-targets-20261128:end -->

<!-- manin-laurent-feasibility-20261128:start -->
- [Manin bilinear arithmetic and Laurent feasibility](ManinLaurentFeasibility/README.md) — exact observational classification, support thresholds, and finite Whitehead realizations.
<!-- manin-laurent-feasibility-20261128:end -->

<!-- kalai-lp-crossovers-20261128:start -->
- [Linear programming crossovers](KalaiLinearProgrammingCrossovers/README.md) — polytope metrics in character schemes, simplex extensions, bounded noise, tensor rank and tropical feasibility.
<!-- kalai-lp-crossovers-20261128:end -->

<!-- top50-crossovers-20261128:start -->
- [Top 50 crossovers](Top50Crossovers/README.md) — alternating tensor rank, integral trace families, spherical Hanner deficits, and finite-cover character descent.
<!-- top50-crossovers-20261128:end -->

<!-- kapovich-millson-cusp-and-germs-20261128:start -->
- [Peripheral obstructions and character-germ realizations](KapovichMillsonCuspAndGerms/README.md) — twisted-cubic obstruction, one-cusp sharpness, and exact compact charts.
<!-- kapovich-millson-cusp-and-germs-20261128:end -->

<!-- kapovich-millson-frontier-20261128:start -->
- [The Kapovich–Millson character-singularity frontier](KapovichMillsonFrontier/README.md) — orientation-cover fixed loci, sharp critical sections, and peripheral transfer.
<!-- kapovich-millson-frontier-20261128:end -->

<!-- su2-exact-chart-20261128:start -->
- [Exact charts at dense SU(2) representations](KapovichMillsonExtensions/SU2ExactChart.md) — removes the étale covering of Kapovich–Millson Remark 1.5 in the compact case: exact Zariski chart X′ × SL₂ᵏ × PGL₂ with explicit inverse, via an icosahedral frame, Cayley-vector points, order-three lines and von Staudt gadgets.
<!-- su2-exact-chart-20261128:end -->

<!-- kapovich-millson-manin-20261128:start -->
- [Kapovich–Millson and Manin crossovers](KapovichMillsonManin/README.md) — integral trace fibres, degree-one boundary extension, and sharp cone counts.
<!-- kapovich-millson-manin-20261128:end -->

<!-- kapovich-millson-extensions-20261128:start -->
- [Extensions of Kapovich–Millson universality](KapovichMillsonExtensions/README.md) — derived hyperbolic transfer, exact algebraic charts, and obstructions for cone points and knots.
<!-- kapovich-millson-extensions-20261128:end -->

<!-- deep-riemann-hypothesis-gl1-20261128:start -->
- [Deep Riemann Hypothesis for Dirichlet L-functions: progress report](DeepRiemannHypothesisGL1/README.md) — the exact GRH-to-DRH gap, the origin of the √2, a limitation on averaged inputs, an almost-all-characters sketch, and numerics; the conjecture remains open.
<!-- deep-riemann-hypothesis-gl1-20261128:end -->

<!-- kapovich-millson-question-82-20261128:start -->
- [Kapovich–Millson Question 8.2](KapovichMillsonQuestion82/KapovichMillsonQuestion82.md) — closed hyperbolic universality for SL2, with an obstruction for orientable sources.
<!-- kapovich-millson-question-82-20261128:end -->

<!-- cook-levin-crossovers-20261128:start -->
- [Quantitative Cook–Levin crossovers](CookLevinCrossovers/README.md) — cut polynomials, Heisenberg representation schemes, smooth affine point counting, rank completion, and quiver subrepresentations.
<!-- cook-levin-crossovers-20261128:end -->

<!-- headline-research-proofs-20261128:start -->
- [New results from four research routes](HeadlineResearchProofs/README.md) — fixed three-manifold extension, determinant border rank and rigidity, global-field hypersurface smoothing, and Rademacher Hanner.
<!-- headline-research-proofs-20261128:end -->

<!-- kenwu-crossovers-20261127:start -->
- [Thirteen Ken Wu Lab and MathProofs crossovers](KenWuCrossovers/README.md) — sharp phase moments, scheduling configuration LPs, matching spectral extrema and further proofs.
<!-- kenwu-crossovers-20261127:end -->

<!-- affine-scheme-crossovers-20261127:start -->
- [Nine extensions of relative affine-scheme realization](AffineSchemeCrossovers/README.md) — closed aspherical targets, analytic restriction, derived zero loci, and six further results.
<!-- affine-scheme-crossovers-20261127:end -->

<!-- top10-crossovers-20261127:start -->
- [Scheme realization, spherical Hanner curvature, and étale tensor proof degree](Top10CrossoverProofs/README.md) — November crossover manuscripts.
<!-- top10-crossovers-20261127:end -->

<!-- oneill-crossovers-20261127:start -->
- [November maths-release crossover proofs](OneillCrossovers/README.md) — nine arguments on coloring, arithmetic, group rings and tensors.
<!-- oneill-crossovers-20261127:end -->

<!-- top100-ranks31-100-20261127:start -->
- [Informal proofs and audit for ranks 31–100](Top100InformalProofs/README.md) — research manuscripts, public proof links, and source gaps for the November portfolio.
<!-- top100-ranks31-100-20261127:end -->

<!-- top30-informal-proofs-20261127:start -->
- [Top 30 informal proof audit and additions](Top30InformalProofs/README.md) — proof texts, dependencies, and open or source-missing claims for the 27 November portfolio.
<!-- top30-informal-proofs-20261127:end -->

<!-- top30-handoff-20261127:start -->
- **[Top 30 research register — 27 November 2026](PortfolioTop30/Handoff20261127.md)**. All 30 handoff entries with scope, verification status, dependencies and links to available proofs.
<!-- top30-handoff-20261127:end -->

<!-- postnikov-extension-degrees:start -->
- **[Computability degrees of unbounded-dimensional extension](PostnikovExtensionDegrees/README.md)**. Written proofs that arbitrary computably enumerable degrees occur for fixed simply connected simplicial abelian targets, and that degreewise listability can still give decidable extension outside NP.
<!-- postnikov-extension-degrees:end -->

<!-- mixed-diagram-trichotomy:start -->
- **[Mixed trichotomy for coherent quadratic Postnikov diagrams](MixedDiagramTrichotomy/README.md)**. Written proof of P, NP-complete and computably enumerable complete classifications over arbitrary fixed finite indexing categories under one boundary and period-probe interface.
<!-- mixed-diagram-trichotomy:end -->

<!-- general-postnikov-complexity:start -->
- **[Complexity of relative lifting for finite Postnikov towers](GeneralPostnikovComplexity/README.md)**. Written proofs of the finite-homotopy dichotomy at arbitrary depth, a rationally split NP upper bound, and undecidability for rational nonsplitting with full lower-degree probes.
<!-- general-postnikov-complexity:end -->

<!-- higher-postnikov-trichotomy:start -->
- **[Arithmetic constraints on three-stage Postnikov lifts](HigherPostnikovTrichotomy/README.md)**. Written proof of a polynomial-time, NP-complete, and computably enumerable complete trichotomy including targets whose final obstruction depends on the intermediate lift.
<!-- higher-postnikov-trichotomy:end -->

<!-- mixed-postnikov-trichotomy:start -->
- **[Arithmetic constraints on quadratic Postnikov lifts](MixedPostnikovTrichotomy/README.md)**. Written proofs of a polynomial-time, NP-complete, and computably enumerable complete classification for cochain-boundary extension coupled to equality-congruence arithmetic.
<!-- mixed-postnikov-trichotomy:end -->

<!-- november-2026-proof-intake -->
- **[Single equations in free class-two nilpotent groups](FreeClassTwoSingleEquation/README.md)**. A written decision proof uniform in rank, using symplectic orbits and strong approximation.
- **[Unique products through Hirsch length three](UniqueProductHirschThree/Proof.md)**. A written classification for torsion-free virtually nilpotent groups, with six exact finite certificates covering the Heisenberg cases.
- **[Negative support in four-variable entropy inequalities](FourVariableEntropySupport/README.md)**. A written proof classifies the minimal negative supports of valid non-Shannon inequalities and gives sharp five-coordinate certificates.
- **[Heisenberg quotients of three-manifold groups](HeisenbergThreeManifoldSurjection/README.md)**. A written characterization by the mod-$p$ Betti number and triple cup product gives polynomial-time decision for odd primes.
- **[Massey product complexity](MasseyProductComplexity/PROOF.md)**. Written proofs of polynomial-time lower-length tests and arithmetic completeness for fourfold vanishing on two-complexes with degree-one inputs.
- **[Polynomial-time recognition of co-H-spaces](CoHSpaceRecognition/README.md)**. A written decision proof for fixed connectivity $c-1$ and dimension at most $4c-2$, including simply connected complexes through dimension six.
- **[Poonen’s two-extra-dimensions question](PoonenDimensionReduction/README.md)**. A written norm-pencil reduction from rational points on varieties of dimension at most $n$ to smooth projective geometrically integral varieties of dimension exactly $n+2$.
- **[Equality–congruence CSP classification and witnesses](EqualityCongruenceCSP/README.md)**. Written proofs of the block-generic Taylor criterion, constructive polynomial-time search and exact solution geometry, and a two-sort separation example.
- **[Nilpotent solutions of linear-system games](NilpotentLinearSystemGames/README.md)**. Written proofs of classical solvability below the least prime divisor of the modulus and fixed-template NP-completeness when a magic-square solution exists.
- **[Deciding pre-injectivity of group cellular automata](GroupCAPreinjectivity/README.md)**. A written proof reduces the group-subshift decision problem to finite rank tests over rational function fields.
- **[Taylor operations and Postnikov spaces](TaylorPostnikovSpaces/README.md)**. Written proofs of the two-stage characterization, explicit arithmetic examples, equal-axis and compactness theorems, and local-to-global H-space gluing.
- **[Conservative Mal’cev and majority imply weighted balance](ConservativeMalcevMajority/README.md)**. The written proof covers arbitrary positive unary weights, every pp-definable relation, and monotone read-once solution formulas.

<!-- ceva-determinant-extensions:start -->
- **[Four extensions of the Ceva determinant compiler](CevaDeterminantExtensions/README.md)** — Calibrated stabilizer counts, modular witness costs, conditional Segre characters and precision-lifting obstructions.
<!-- ceva-determinant-extensions:end -->

<!-- polyhedral-tensor-determinants:start -->
- **[Geometry and determinant-one tensor isomorphism](PolyhedralTensorDeterminants/README.md)** — Ceva tests, polygon holonomy, Platonic face incidences and the surface Bockstein.
<!-- polyhedral-tensor-determinants:end -->

<!-- principal-unit-determinants:start -->
- **[Four principal-unit determinant results](PrincipalUnitDeterminants/README.md)** — Uniform ring reductions, prescribed quotient profiles, square-zero extensions and unit-group recovery from truncations.
<!-- principal-unit-determinants:end -->

<!-- determinant-one-correction:start -->
- **[Four results on determinant-one correction](DeterminantOneCorrection/README.md)** — Supplied-transporter hardness over finite local rings, exact cube-zero and square-zero field results, and counted sign edits for marked multiplication tensors.
<!-- determinant-one-correction:end -->

<!-- multiplication-tensor-determinants:start -->
- **[Four determinant results for multiplication tensors](MultiplicationTensorDeterminants/README.md)** — Tensor Isomorphism hardness with a supplied ordinary transporter, exact étale descent, group-algebra determinants and pure-power orbit counts.
<!-- multiplication-tensor-determinants:end -->

<!-- blind-grochow-twohundred:start -->
- **[Two hundred universal results from structural proof search](BlindGrochowTwoHundred/README.md)** — Universal results on extension tests, determinant ranges, form transport and robust rank tests.
<!-- blind-grochow-twohundred:end -->

<!-- blind-grochow-thousand:start -->
- **[One thousand checked isomorphism leads](BlindGrochowThousand/README.md)** — Four generated proof batches for Frobenius tests, matrix transport, cubic weights and rank-preserving binary projections.
<!-- blind-grochow-thousand:end -->

<!-- blind-grochow-hundred:start -->
- **[One hundred Lean theorems from structural search](BlindGrochowHundred/README.md)** — Formal results on Frobenius tests, matrix transports, algebra contractions and linear probe compression.
<!-- blind-grochow-hundred:end -->

<!-- blind-grochow-ten:start -->
- **[Ten Lean proofs from a four-worker structural search](BlindGrochowTen/README.md)** — Results on Frobenius recovery, matrix conjugacy and algebra transporters, with a reusable planner and independent proof audit.
<!-- blind-grochow-ten:end -->

<!-- blind-grochow-profiles:start -->
- **[Sharp dimensions for tensor and matrix isomorphism tests](BlindGrochowProfiles/README.md)** — Unique first collisions for finite étale tensor tests, a binary-budget complexity theorem, and exact identity degrees for locally conjugate matrix tuples. Written proofs with eight Lean-checked components.
<!-- blind-grochow-profiles:end -->

<!-- blind-dag-connections:start -->
- **[Anonymous structural search in the Lean DAG](BlindDAGConnections/README.md)** — Reproducible port searches, finite score certificates for small-product sets, and a sharp permutation cycle-profile cutoff. Thirteen Lean declarations passed kernel and axiom checks.
<!-- blind-dag-connections:end -->

<!-- pc-tensor-consequences:start -->
- **[Four consequences for tensor-isomorphism proof complexity](PCTensorConsequences/README.md)** — Four graph-to-tensor routes in odd characteristic, sparse integral tensors with prescribed easy characteristics, and an affine-space description of an isomorphism transporter.
<!-- pc-tensor-consequences:end -->

<!-- pc-graph-tensor-routes:start -->
- **[Two graph-to-tensor reductions in Polynomial Calculus](PCGraphTensorRoutes/README.md)** — Constant-degree equivalence of the incidence and Grigoriev FGS routes over every field under the stated isolate conventions. Includes matrix-space conjugacy, code tensors, executable checks, and four Lean-checked lemmas.
<!-- pc-graph-tensor-routes:end -->

<!-- binary-subcode-algorithms:start -->
- **[Binary subcode containment and two-prime epimorphism counts](BinarySubcodeAlgorithms/README.md)** — Deterministic single-exponential exact counting and witness construction for bounded branchwidth with arbitrary dimension gap. Includes type-multiplicity and weight-span results, executable controls, and two Lean-checked lemmas.
<!-- binary-subcode-algorithms:end -->

<!-- cubic-linear-carriers:start -->
- **[Single-tensor reductions for characteristic-three cubics](CubicLinearCarriers/README.md)** — One ordinary tensor of side at most 2n + 9 for every refinement of a polarization meeting two rank tests, with transporter recovery. Other sufficient classes, a matrix subgroup construction for arbitrary cubics, and a Lean-checked block comparison lemma.
<!-- cubic-linear-carriers:end -->

<!-- fixed-vertex-margin:start -->
- **[Exact affine instability for fixed-vertex layered quivers](FixedVertexMargin/README.md)** — Polynomial-bit algorithms over the rationals and finite fields for the squared margin and optimal flags. Three vertices require logarithmically many principal-filtration queries. Written proofs, exact controls, and one Lean-checked pooling identity.
<!-- fixed-vertex-margin:end -->

<!-- matrix-inverse-axioms:start -->
[Inverse axioms and matrix proof complexity](MatrixInverseAxioms/RESULTS.md) gives a factorial-versus-polynomial sparse Polynomial Calculus separation on the same matrix inputs, exact degree formulas for quiver and mixed-graph encodings, and a deterministic finite-field degree algorithm without factoring. The main results are written proofs. Lean verifies the two preparation identities.
<!-- matrix-inverse-axioms:end -->

<!-- strange-convex-four:start -->
- **[Four unexpected bridges from parametric discrete convexity](StrangeConvexFour/README.md)** — Toric bundles, dimer statistical mechanics, graph sandpiles, and multiparameter persistent homology.
<!-- strange-convex-four:end -->

<!-- parametric-convex-four:start -->
- **[Four parametric discrete-convexity results for isomorphism](ParametricConvexFour/README.md)** — Exact tensor instability, sharp diagonal invariants, valuated matroid normalization, and sparse polymatroid reconstruction.
<!-- parametric-convex-four:end -->

<!-- ordinary-even-ti-source-probe-progress:start -->
- **[Ordinary even-order tensor isomorphism, native scalar probe progress](OrdinaryEvenTILean/Runtime/SourceProbeProgress.md)** — Lean-checked signed CRT decoding, inverse-gauge support, and native scalar probe components. The end-to-end theorem remains conditional on the full controller executions.
<!-- ordinary-even-ti-source-probe-progress:end -->

<!-- sparse-matrix-proof-bounds:start -->
[Sparse matrix proof bounds](SparseMatrixProofBounds/RESULTS.md) gives written proofs for Question 7.3 of Galesi, Grochow, Pitassi and She. For diagonal projections with a unit rank gap and proportional ranks and nullities, conjugacy has sharp quadratic-logarithmic size and congruence has sharp quartic exponent. General sparse size remains open. Lean verifies the ordered coloring lemma.
<!-- sparse-matrix-proof-bounds:end -->

<!-- dieudonne-four:start -->
- **[Four Cartier–Dieudonné results for isomorphism](DieudonneFour/README.md)** — Free tensor compilation with exact transporter fibers, deterministic transporter counting, prescribed extension degrees, and recovery from subgroup parameter schemes.
<!-- dieudonne-four:end -->

<!-- general-congruence-sparse-conjugacy:start -->
[General congruence degree and sparse conjugacy](GeneralCongruenceSparseConjugacy/RESULTS.md) gives a written instance-wise formula over every field for the congruence-degree part of Open Question 7.3 of Galesi, Grochow, Pitassi and She. It also gives sharp sparse conjugacy exponents for fixed-gap diagonal families and for the unequal-trace worst case in arbitrary coordinates. Dirichlet GRH bounds a common prime preserving the geometric sparse optima. Lean verifies the integral coefficient-isolation lemma.
<!-- general-congruence-sparse-conjugacy:end -->

<!-- rank-condenser-four:start -->
- **[Four rank-condenser results for sharp matrix substitutions](RankCondenserFour/README.md)** — Exact adaptive probe counts, lossless spectral compression, deterministic rank-layer probes, and preservation of nonreduced rank-drop schemes.
<!-- rank-condenser-four:end -->

<!-- exact-matrix-proof-degrees:start -->
[Exact proof degree for matrix conjugacy](ExactMatrixProofDegrees/RESULTS.md) gives an instance-wise formula over every field for the conjugacy-degree part of Galesi, Grochow, Pitassi and She’s Open Question 7.3. Companion results include sharp Rank Principle bounds, bounded-mode tensor IPS certificates, and shortest joint prime tests for abelian number fields using Dirichlet GRH. The general results have written proofs. Lean verifies two finite-sum lemmas for the prime tests.
<!-- exact-matrix-proof-degrees:end -->

<!-- tisl-unusual-eight:start -->
- **[Eight sufficient theorems for TI versus TI_SL](TISLUnusualEight/README.md)** — Higher-rank ramification, real-closed orientation, graph incidence parity, and elliptic theta-group transport.
<!-- tisl-unusual-eight:end -->

<!-- first-rank-drop-four:start -->
- **[Four extensions of projective schemes at the first rank drop](FirstRankDropFour/README.md)** — Several projective schemes in one tensor-isomorphism pencil, unmarked recovery, polarized deformations, and parsimonious point counting.
<!-- first-rank-drop-four:end -->

<!-- matrix-congruence-and-prime-genera:start -->
[Matrix proof complexity and joint prime tests](MatrixCongruenceAndPrimeGenera/RESULTS.md) gives sharp sparse Polynomial Calculus bounds and short circuit IPS certificates for odd finite-field congruence with field equations, instance-wise conjugacy degree bounds, asymptotics and factorization complexity for abelian tensor genera, and equal-degree joint prime thresholds. The general arguments are written proofs. Lean verifies the graph incidence lemma used in the factorization reduction.
<!-- matrix-congruence-and-prime-genera:end -->

<!-- sharp-substitution-four:start -->
- **[Four consequences of the sharp matrix-substitution threshold](SharpSubstitutionFour/README.md)** — Arbitrary projective schemes at the first separating size, quadratic-kernel recovery under rational calculus, and exact commuting and symmetric coefficient thresholds.
<!-- sharp-substitution-four:end -->

<!-- dirichlet-grochow-prime-tests:start -->
[Prime tests and transporter certificates](DirichletGrochowPrimeTests/RESULTS.md) give exact tensor-side thresholds for joint prime counts on rational abelian forms of the diagonal tensor, modular IPS certificates for determinant-constrained marked modules, a sufficient transporter construction with one projective mode specified, and cyclotomic Galois transport for sparse labels. The subgroup-table lower bound of 30 and its attainment have Lean audits. The general proofs are written mathematical arguments.
<!-- dirichlet-grochow-prime-tests:end -->

<!-- slice-similarity-four:start -->
- **[Four extensions of identical slice similarity](SliceSimilarityFour/README.md)** — Rational canonical forms of small substitutions, conjugate subgroup restrictions, smooth projective varieties, and exact distinction thresholds.
<!-- slice-similarity-four:end -->

<!-- hessian-four:start -->
- **[Four extensions of the fixed-Hessian construction](HessianFour/README.md)** — Identical slice similarity, recovery from singular schemes, rank intervals at fixed Hessian, and polynomial-time decoding in hidden bases.
<!-- hessian-four:end -->

<!-- symmetric-final-four:start -->
- **[Four extensions of fully symmetric final-digit tensor isomorphism](SymmetricFinalFour/README.md)** — Fixed Hessian fibers, four ambient degeneration tests, stabilizer schemes, and exact determinant profiles and counts.
<!-- symmetric-final-four:end -->

<!-- final-digit-four:start -->
- **[Four extensions of final-digit tensor isomorphism](FinalDigitFour/README.md)** — Symmetric tensors with fixed invertible slices, ambient orbit closures, conjugacy of abelian matrix subgroups, and exact orbit and transporter counts.
<!-- final-digit-four:end -->

<!-- fixed-ring-four:start -->
- **[Four extensions of tensor isomorphism over fixed finite rings](FixedRingFour/README.md)** — Literature audit, complete tensor isomorphism in the final digit, algorithms for arbitrary precision and prescribed residue maps, and exact counts of tame lift classes.
<!-- fixed-ring-four:end -->

<!-- cubic-anchor-four:start -->
- **[Four extensions of the cubic relation z³ = f](CubicAnchorFour/README.md)** — A priority audit and four written proofs on prime-field descent, filtered deformation geometry, mixed extension fields, and sharp local-ring lift counts. Includes finite controls and a Lean-checked supporting identity.
<!-- cubic-anchor-four:end -->

<!-- tisl-pencils-orbits:start -->
- **[Special-linear tensor isomorphism on pencils and structured tensors](TISLPencilsAndOrbits/README.md)** — A deterministic polynomial-time decision proof for every finite-field matrix pencil, generic three-slice orbit splitting, and determinant reductions through quadratic relations and centroid layers. The unrestricted reduction remains open.
<!-- tisl-pencils-orbits:end -->

<!-- tisl-synthesis:start -->
- **[Same-field reductions toward special-linear tensor isomorphism](TISLSynthesis/README.md)** — Four scoped results on exterior constraints and castling, local Frobenius orientation, regular finite-field pencils, and determinant cosets. Includes written proofs and finite controls.
<!-- tisl-synthesis:end -->

<!-- grochow-cubic-closures:start -->
- **[Four extensions of the pure-cube orbit-closure criterion](GrochowCubicClosures/README.md)** — Written proofs of an explicit boundary conductor, ordinary tensor degeneration reductions, Frobenius-thickened incidence fibers and normalization, and orbit closures of cubic systems with variable outputs. Includes finite controls and a Lean-checked auxiliary identity.
<!-- grochow-cubic-closures:end -->

<!-- grochow-pure-cube:start -->
- **[Four consequences of the characteristic-three pure-cube fiber](GrochowPureCube/README.md)** — Priority audit and written proofs on cubic orbit closures, a quadratic-side three-tensor reduction over commutative rings, ordered cubic systems, and exact affine transporters. Includes finite controls and a Lean-checked auxiliary identity.
<!-- grochow-pure-cube:end -->

<!-- grochow-cubic-depth:start -->
- **[Four extensions of the cubic multiplication-tensor construction](GrochowCubicDepth/README.md)** — Written proofs of exact cubic equivalence algorithms in characteristic three, determinant-preserving integral tensor encodings, local singularity transfer for tensor orbit closures, and affine polynomial equivalence over arbitrary rings. Includes finite controls and a Lean-checked auxiliary identity.
<!-- grochow-cubic-depth:end -->

<!-- grochow-cubic-four:start -->
- **[Four extensions of the cubic jet-algebra reduction](GrochowCubicFour/README.md)** — Written proofs of arbitrary-ring determinant profiles, linear-size local algebra encodings and refutation-degree bounds, exact directional tensor degeneration, and two-way proof-degree simulations. Includes finite controls and one Lean-checked auxiliary identity.
<!-- grochow-cubic-four:end -->

<!-- grochow-far-dag-ii:start -->
- **[Four further bridges to Grochow's work](GrochowFarDAGII/README.md)** — Form equivalence over arbitrary fields, programmable tensor isomorphism across intermediate fields, exact recoding hardness for positive stochastic sources, and sharp path-law bounds for Markov compression. Includes complete written arguments, finite controls, and one Lean-checked auxiliary identity.
<!-- grochow-far-dag-ii:end -->

<!-- raw-ternary-tensor-orientation:start -->
[Raw ternary tensor orientation](RawTernaryTensorOrientation/MatrixSummand.md) — AI-assisted informal proofs. A polynomial-size matrix summand preserves every transporter determinant triple on arbitrary inputs while removing invariant ternary line frames. A separate [raw cubic graph tensor algorithm](RawTernaryTensorOrientation/Proof.md) recognizes and canonizes hidden graph tensors under SL, including repeated components. The unrestricted containment remains open. Includes a Lean-checked ideal identity and executable controls.
<!-- raw-ternary-tensor-orientation:end -->

<!-- grochow-far-dag:start -->
- **[Four distant bridges to Grochow's work](GrochowFarDAG/README.md)** — Written proofs of graph isomorphism within one integral tensor genus, unitary Pauli-basis equivalence through ordinary class-two groups, a sharp one-permanent approximation for hypergraphic matroid unions, and exact rotor-routing compression on ribbon covers. Includes finite controls, one Lean-checked auxiliary lemma, and proposed placements in the research briefing.
<!-- grochow-far-dag:end -->

<!-- grochow-holonomy-advances:start -->
- **[Four advances on tensor isomorphism from holonomy](GrochowHolonomyAdvances/README.md)** — Informal proofs of GI reductions for higher-dimensional field-multiple blocks, noncommutative semisimple holonomy, commuting holonomy with nilpotent radicals, and unbounded cycle length under a local cycle-rank bound. Includes exact isomorphism counts in the field-multiple class, cactus GI-completeness, finite controls, and a Lean-checked auxiliary generator-agreement lemma.
<!-- grochow-holonomy-advances:end -->

<!-- grochow-lean-intake-crossovers:start -->
[GrochowLeanIntakeCrossovers research notes](GrochowLeanIntakeCrossovers/AUDIT.md) — AI-assisted informal proofs. Polynomial-time Fitting-free Cayley-table canonization, VNP completeness for canonical IPS with maximum-degree-nine negative 2-CNF prefixes over fields of size greater than two, determinant-resolved isomorphism of weighted cubic graph tensors, and symbolic subgraph circuits with supplied bounded cut-rank factors. Includes two independently kernel-checked algebraic identities.
<!-- grochow-lean-intake-crossovers:end -->

<!-- grochow-tsp-iso-advances:start -->
- **[Four candidates for the Grochow top 30](GrochowTspIsoAdvances/README.md)** — Informal proofs of a polynomial-size GI encoding for tensors with semisimple holonomy, an accuracy–aspect-ratio LP lower bound for Hamming TSP, a sharp Weisfeiler–Leman bound for edited TSP terminal profiles, and a randomized rank-parameter algorithm for Rural Postman with prescribed binary holonomy. Includes finite controls and a Lean-checked arithmetic gate identity.
<!-- grochow-tsp-iso-advances:end -->

<!-- grochow-tsp-bridges:start -->
- **[Four TSP results from Grochow's combinatorial framework](GrochowTspBridges/README.md)** — Informal proofs of near-exact shared LP lower bounds for metric TSP, an optimal splicing certificate for projective ATSP lifts, a crossing bound for prescribed-holonomy Rural Postman, and an exact shortcut-edit oracle for tree-based TSP and prize-collecting variants. Includes reproducible controls and a Lean-checked path parity lemma.
<!-- grochow-tsp-bridges:end -->

<!-- combinatorial-grochow-bridges:start -->
- **[Four combinatorial bridges to Grochow's work](CombinatorialGrochowBridges/README.md)** — Informal proofs of a Newton-polytope compiler for monotone permanent-oracle circuits and a guarded-assignment extension theorem, a tensor-equivalence reduction with gain-graph algorithms, flow-certified Unique Games contraction, and a Weisfeiler–Leman bound for joint graph-edit profiles. Includes reproducible controls and a Lean-checked auxiliary multiset lemma.
<!-- combinatorial-grochow-bridges:end -->

<!-- recursive-determinant-ti:start -->
- **[Recursive determinant reductions to ordinary TI](RecursiveDeterminantTI/README.md)** — Cube-kernel induction, symplectic and relation descent, principal adjoint filtrations, and signed independent hierarchies over the ternary field. Written proofs with supporting Lean identities.
<!-- recursive-determinant-ti:end -->

<!-- two-scalar-centroid-ti:start -->
- **[One-instance TI reductions with two scalar centroids](TwoScalarCentroidTI/README.md)** — Intrinsic symplectic determinant lines, multicolor graph records, cube-kernel syzygies and Cartesian graph orientation over the ternary field. Written proofs with three Lean-checked supporting identities.
<!-- two-scalar-centroid-ti:end -->

<!-- scalar-centroid-orientation:start -->
- **[Determinant records for scalar-centroid cube-zero algebras](ScalarCentroidOrientation/README.md)** — Exact dual relation orientation and a two-centroid normal form, with one ordinary ternary TI instance on stated syzygy, graph and odd-orbit classes. Written proofs with three Lean-checked supporting lemmas.
<!-- scalar-centroid-orientation:end -->

<!-- cubic-transporters-and-ti:start -->
- **[Cubic transporters and special-linear tensor isomorphism](CubicTransportersAndTI/README.md)** — Exact ring-valued cubic transporters preserve the ternary sign in the cube-zero normal form. Frobenius and centroid determinant records and paired-adjoint corrections give single ordinary TI instances on stated classes. Written proofs with four Lean-checked supporting lemmas.
<!-- cubic-transporters-and-ti:end -->

<!-- quantitative-tensor-degeneration-vii:start -->
- **[Quantitative tensor degeneration VII](QuantitativeTensorDegenerationVII/README.md)** — Exact cubic transporters over rings, cancellation beyond associative catalysts, a sharp face-incidence threshold for cap optimization, and exact orders for regular multiplication pencils. Written proofs with three Lean-checked supporting statements.
<!-- quantitative-tensor-degeneration-vii:end -->

<!-- quantitative-tensor-degeneration-vi:start -->
- **[Quantitative tensor degeneration VI](QuantitativeTensorDegenerationVI/README.md)** — Sharp catalyst-size tradeoffs, compact witness circuits and hard exact optimization, optimal multiplication pencils, and characteristic-two cubic degeneration. Written proofs with three Lean-checked supporting statements.
<!-- quantitative-tensor-degeneration-vi:end -->

<!-- quantitative-tensor-degeneration-v:start -->
- **[Quantitative tensor degeneration V](QuantitativeTensorDegenerationV/README.md)** — Exact diagonal orders across characteristics, optimal algebra catalysts, sharp terminal-cap clearing, and exponential Laurent complexity of sparse cubics. Written proofs with three Lean-checked supporting statements.
<!-- quantitative-tensor-degeneration-v:end -->

<!-- quantitative-tensor-degeneration-iv:start -->
- **[Quantitative tensor degeneration IV](QuantitativeTensorDegenerationIV/README.md)** — A growing diagonal-source gap, exact sparse power orders, unrestricted algebra catalyst cancellation, and exponential Laurent complexity for two-step nilpotent Lie laws. Written proofs with three Lean-checked supporting identities.
<!-- quantitative-tensor-degeneration-iv:end -->

<!-- quantitative-tensor-degeneration-iii:start -->
- **[Quantitative tensor degeneration III](QuantitativeTensorDegenerationIII/README.md)** — Exact diagonal-source orders beyond Loewy degree, exact power and catalyst costs, and exponential ramification for sparse Lie laws. Written proofs with three Lean-checked supporting statements.
<!-- quantitative-tensor-degeneration-iii:end -->

<!-- quantitative-tensor-degeneration-ii:start -->
- **[Quantitative tensor degeneration II](QuantitativeTensorDegenerationII/README.md)** — Split conductors, filtered debordering, exact catalyst cancellation, and exponential ramification of sparse relative degenerations. Written proofs with four Lean-checked supporting identities.
<!-- quantitative-tensor-degeneration-ii:end -->

<!-- quantitative-tensor-degeneration:start -->
- **[Quantitative tensor degeneration](QuantitativeTensorDegeneration/README.md)** — Sparse degree-one orbit arcs with exponential relative Laurent pole cost, sharp pencil profiles, quantitative mixed tensor recovery, and determinant-resolved transporter schemes. Written proofs with five Lean-checked supporting identities.
<!-- quantitative-tensor-degeneration:end -->

<!-- oq19-square-zero-orientation:start -->
- [Ternary square-zero orientation](OQ19SquareZeroOrientation/README.md) — one ordinary tensor-isomorphism comparison for the stated classes, with written proofs and four Lean-checked supporting identities.
<!-- oq19-square-zero-orientation:end -->

<!-- oq19-determinant-transfers:start -->
- [Four determinant reductions for Open Question 1.9](OQ19DeterminantTransfers/README.md) — centroid-local determinant cosets, square-zero grade tests, maximal-subfield descent, and intrinsic orientation trees. Written proofs with Lean-checked supporting lemmas.
<!-- oq19-determinant-transfers:end -->

<!-- hoza-grochow-isolation:start -->
- [Four Hoza-to-Grochow isolation transfers](HozaGrochowIsolation/README.md) — smaller class-two group power orbits, simultaneous minor isolation, shared selectors for matrix multiplication, and determinant-constrained tensor transporters. Written proofs with Lean-checked supporting lemmas.
<!-- hoza-grochow-isolation:end -->

<!-- grochow-literature-transfers:start -->
- **[Four algorithmic results for tensor and group isomorphism](GrochowLiteratureTransfers/README.md)** — Written proofs for prescribed determinants over prime-power rings, dyadic tuple isometry with commutative commutant, compact tensor isomorphism with spectral hypotheses, and central epimorphism counts with bounded target radical generator number or bounded derived intersection in the elementary abelian case. Four supporting lemmas checked in Lean.
<!-- grochow-literature-transfers:end -->

<!-- grh-valiant-transfers:start -->
- [Four Riemann-to-Valiant transfers](GRHValiantTransfers/README.md) — finite-prime circuit transfer and sharper univariate lower bounds, a VNP-complete quadratic reciprocal, cohomology criteria for border determinantal complexity, and exact symmetric IPS denominators. Written proofs with Lean-checked supporting identities.
<!-- grh-valiant-transfers:end -->

<!-- fixed-type-tensor-isomorphism-methods:start -->
- **[Fixed-type tensor rates and isomorphism methods](DickeAndIsomorphismMethods/README.md)** — Written proofs of 34 exact Dicke entropy cases, the first local–global failures for geometrically diagonal tensors, the leading random tensor stabilizer correction, and two deterministic logspace results for Fitting-free Cayley-table groups.
<!-- fixed-type-tensor-isomorphism-methods:end -->

<!-- masullo-tensor-isomorphism:start -->
- [Four tensor-isomorphism results inspired by Masullo's trace-formula draft](MasulloInspiredTensorIsomorphism/RESULTS.md) — short determinantal certificates, sharp étale tensor dimensions, balanced real tensor isomorphism, and exact special-linear pencil counts. The general proofs are informal, with two finite pencil examples checked in Lean.
<!-- masullo-tensor-isomorphism:end -->

<!-- tensor-group-methods:start -->
- **[Underused methods for tensors and group isomorphism problems](TensorGroupMethods/README.md)** — Written proofs of NP-complete degeneration at exact minimum rank, sharp generic Brauer obstructions, exact p-adic local transport, and group epimorphism counting by extension-class orbits.
<!-- tensor-group-methods:end -->

<!-- tensor-degeneration-fallout:start -->
- **[Consequences of mixed tensor degeneration universality](TensorDegenerationFallout/README.md)** — Written, internally reviewed proofs of a balanced-width degeneration compiler, strict arithmetic reductions with prescribed local geometry, explicit exponentially branching orbit closures, and universality near minimum rank.
<!-- tensor-degeneration-fallout:end -->

<!-- alpoge-grochow-further-transfers:start -->
- [Four further transfers from Alpöge's Riemann release to tensor isomorphism](AlpogeGrochowFurtherTransfers/RESULTS.md) — nonabelian Frobenius, quadratic norm-one obstructions, all-depth marked canonization, and square-zero multiplication isotopes.
<!-- alpoge-grochow-further-transfers:end -->

<!-- mixed-tensor-degenerations:start -->
- **[Mixed tensor degeneration and related transfers](MixedTensorDegenerations/README.md)** — Written, internally reviewed reduction of fixed mixed directional degeneration to ordinary three-tensor degeneration, with smooth equivalence at encoded points. Includes exact counting transfers, intrinsic support compression, promised spectral canonization, and higher-order Polynomial Calculus simulations.
<!-- mixed-tensor-degenerations:end -->

<!-- alpoge-grochow-four-engines:start -->
- [Four transfers from Alpöge's Riemann release to tensor isomorphism](AlpogeGrochowFourEngines/RESULTS.md) — abelian prime signatures under Dirichlet GRH, finite-ring unitary TI, quadratic norm descent, and exact high-depth tensor transport.
<!-- alpoge-grochow-four-engines:end -->

<!-- grochow-open-problem-solutions-2:start -->
- [Further answers from the Grochow open-problem catalog](GrochowOpenProblemSolutions2/README.md) — six written answers including exact determinant partition rank, finite Lie exponent for real special linear groups in order at least three, and a promised-input DNF lower bound for abelian group isomorphism. Includes finite replays, a Lean-checked supporting identity, and catalog literature corrections.
<!-- grochow-open-problem-solutions-2:end -->


<!-- ternary-one-sign-square-zero:start -->
- [Ternary one-sign congruence and the square-zero normal form](TernaryOneSignCongruence/RESULTS.md) — exact all-input preprocessing to a matchable symplectic square-zero pencil, plus ordinary TI reductions on stated families and supporting Lean identities.
<!-- ternary-one-sign-square-zero:end -->

<!-- grochow-open-problem-solutions:start -->
- [Six answers from the Grochow open-problem catalog](GrochowOpenProblemSolutions/README.md) — shallow group simplicity and Fitting-free epimorphisms, the sharp degree bound for prime-cyclic rational invariants, complete-uniform tensor-network rate equality, and two determinant-extraction results. Written proofs, finite replays, and three Lean-checked supporting lemmas.
<!-- grochow-open-problem-solutions:end -->


<!-- alpoge-trace-gram-tisl:start -->
- [Trace Gram methods for TI and special-linear TI](AlpogeTISL/RESULTS.md) — finite-field reductions for split Pfaffian pencils, semisimple multiplication isotopes, centroid field blocks and orthogonal residuals, with supporting Lean audits.
<!-- alpoge-trace-gram-tisl:end -->

<!-- ns-ternary-tisl-four:start -->
- [Navier–Stokes methods for the ternary TI and SL-TI comparison](NavierStokesTISL4/RESULTS.md) — exact ordinary-TI reductions on explicit four-class families, plus Pfaffian and cut-tree sign reductions, with supporting Lean audits.
<!-- ns-ternary-tisl-four:end -->

<!-- class-two-subgroup-transport:start -->
- [Class-two subgroup transport](ClassTwoSubgroupTransport/README.md) — ordinary class-two decision suffices for up to three arbitrary actual subgroup marks in exponent-four groups, and for several precisely stated mixed-exponent and bounded-rank families. Written reductions, two Lean-checked linear lemmas, and finite replays.
<!-- class-two-subgroup-transport:end -->

<!-- navier-stokes-grochow-transfers:start -->
- [Four Navier–Stokes technique transfers to Grochow problems](NavierStokesGrochowTransfers/RESULTS.md) — degree-eight exponential Kempf weights and scoped theorems for Polynomial Calculus, alternating matrix tuple isometry, and group epimorphism. Written proofs with separately audited Lean lemmas.
<!-- navier-stokes-grochow-transfers:end -->

<!-- alpoge-grochow-reductions:start -->
- [Four tensor orbit results using the Alpöge release](AlpogeGrochow/RESULTS.md) — TOCI for a single diagonal orthogonal 3-tensor, cyclic étale ranks, quaternion SL panels, and companion pencils. Includes three Dirichlet-GRH deductions and one audited Lean sublemma.
<!-- alpoge-grochow-reductions:end -->

<!-- class-two-oracle-applications:start -->
- [Four applications of the class-two decision oracle](ClassTwoOracleApplications/README.md) — unbounded-class metabelian groups, actual subgroup transport, central-shift normalizers, and exact finite-ring and bimap counts. Written proofs with Lean-checked supporting declarations.
<!-- class-two-oracle-applications:end -->

<!-- grochow-research-synthesis:start -->
- [Group isomorphism, closed tensor orbits, and field descent](GrochowResearchSynthesis/README.md) — black-box search and counting for class-two and Lazard-range groups, exact exponential GL separating degrees, and tied tensor restriction over field extensions. Written proofs with Lean-checked supporting declarations.
<!-- grochow-research-synthesis:end -->

<!-- ordinary-even-ti-lean-components:start -->
- **[Lean components for almost-all ordinary even-order tensor isomorphism](OrdinaryEvenTILean/README.md)** — Checked uniform coverage, raw trial preparation, and exact signed field-cell and reference-bank compilation. The raw-dispatch completeness and end-to-end binary runtime theorems remain in progress.
<!-- ordinary-even-ti-lean-components:end -->

<!-- p-group-search-fusions:start -->
- **[Four extensions of finite p-group search and counting](PGroupSearchFusions/SylowTowers.md)** — Informal proofs in the Cayley-table model. Search, exact counting, and automorphism generation reduce to decision within the class of groups with normal Sylow towers. [Class-preserving markers](PGroupSearchFusions/ClassPreserving.md) keep the prime, nilpotency class, lower exponent-p class, and exponent, and transfer the recent class-two decision bound to exact counting. [Parallel lifting](PGroupSearchFusions/ParallelLifting.md) gives uniform NC lifting for a prescribed Frattini map and one nonadaptive batch of decision queries for exact counting. [Frattini-flag canonization](PGroupSearchFusions/FrattiniFlagCanonization.md) gives constructive canonical forms in polynomial time for bounded-width flags and raw groups with the stated intrinsic flags.
<!-- p-group-search-fusions:end -->

<!-- symplectic-tensor-fusions:start -->
- **[Four extensions of symplectic tensor isomorphism](SymplecticTensorFusions/OrbitClosures.md)** — Informal proofs building on the Lean-checked equivalence between ordinary and symplectic tensor isomorphism. Orbit-closure intersection for one ordered tensor under independent complex symplectic actions is in P at orders one and two and TOCI-complete at every fixed order at least three. Hyperbolic padding also transfers ordinary degenerations and graded syzygy bounds. [Proof complexity](SymplecticTensorFusions/ProofComplexity.md) transfers degree and sparse-size lower bounds to symplectic three-tensors with prescribed maximal Lagrangian supports. [Ring transporters](SymplecticTensorFusions/RingTransporters.md) extends the equivalence to commutative rings in the stated presentation models, with a transporter-scheme formula and exact counting reductions. [Sparse smoothing](SymplecticTensorFusions/SparseSmoothing.md) gives an explicit one-scalar perturbation and exact decision and counting over sufficiently large finite fields in both odd and even characteristic.
<!-- symplectic-tensor-fusions:end -->

<!-- ordinary-four-ti-fusions:start -->
- **[Extensions of almost-all ordinary four-tensor isomorphism](OrdinaryFourTIFusions/SmoothingAndSimultaneousComparison.md)** — Four informal proof directions building on the ordinary general-linear result. Gives support-optimal smoothing over sufficiently large finite fields and simultaneous comparison over every finite field when the source span contains a squarefree testing combination after extension. The [higher-order theorem](OrdinaryFourTIFusions/EvenOrder.md) gives almost-all decision, search, and exact counting for balanced ordinary tensors of every even order over fixed finite fields, uniformly in the order as the side grows. [Finite local-ring slices](OrdinaryFourTIFusions/LocalRingCoordinates.md) give exact coordinates, transporter counts and determinant profiles, with a companion [geometric descent theorem](OrdinaryFourTIFusions/GeometricDescent.md) bounding the least successful signed extension degree by the side length. [Projective slice recovery](OrdinaryFourTIFusions/ProjectiveSliceCertificates.md) gives linear recovery of all four mode lines and polynomial-size linear IPS certificates for almost all first inputs, with absolute constant Polynomial Calculus degree on the recognized invertible-cut sector.
<!-- ordinary-four-ti-fusions:end -->

<!-- problem-18-further-extensions:start -->
- **[Further extensions of Problem 1.8](Problem18FurtherExtensions/SparseSmoothing.md)** — Four informal proofs building on the verified finite-field orthogonal and unitary tensor-isomorphism algorithm. One scalar along an explicit rank- and support-optimal direction gives exact smoothed comparison, including real and complex comparisons on exact input data. [Unordered-mode isomorphism](Problem18FurtherExtensions/UnorderedModes.md) uses a graph on physical modes for almost-all decision and exact counting in balanced formats. [Dyadic Galois rings at arbitrary precision](Problem18FurtherExtensions/DyadicPrecisionOrthogonalTensorIsomorphism.md) and [square-zero local rings](Problem18FurtherExtensions/SquareZeroLocalRings.md) admit exact orthogonal extension of arbitrary column constraints and retain the finite-field tensor recognition density in residue characteristic two. [Polynomial-calculus certificates](Problem18FurtherExtensions/PolynomialCalculus.md) give constant-degree refutations on the recognized source set, with an explicit odd-field arithmetic exception and matching degree bound in the stated encoding.
<!-- problem-18-further-extensions:end -->

<!-- tensor-spectra-determinants-group-lifts:start -->
- **[Determinant recognition, tensor descent, and group epimorphisms](TensorSpectraDeterminantsGroupLifts/DeterminantRecognition.md)** — Four informal results. Uniform deterministic sparse determinant recognition over finite fields, with witness construction over each fixed field. A [Galois quotient theorem](TensorSpectraDeterminantsGroupLifts/GaloisSpectrumDescent.md) for the full Strassen spectrum, determining the algebraic scalar-extension maps. A small [quiver realization](TensorSpectraDeterminantsGroupLifts/TensorExtensionDegrees.md) of prescribed extension-degree spectra for ordinary and special-linear tensor isomorphism. Polynomial-time [exact counting and search](TensorSpectraDeterminantsGroupLifts/GroupEpimorphisms.md) for Cayley-table epimorphisms to several solvable target classes, including central extensions with unrestricted kernel of a bounded-generator solvable group with abelian Sylows.
<!-- tensor-spectra-determinants-group-lifts:end -->

<!-- evolution-embedding-and-functoriality:start -->
- **[Evolution algebra embeddings, nilpotence, and functorial tensor reductions](EvolutionEmbeddingAndFunctoriality/Results.md)** — Informal answers to Kaygorodov–Martín González–Viruel Questions 10 and 15 and Costoya–Fernández Ouaridi–Viruel Questions 2.3 and 4.7. Gives the complexity of detecting complex idempotents, a graph criterion for principal nilness, a countable-dimensional ideal-embedding theorem, and the sharp field-size threshold for higher-arity embeddings. Also rules out polynomial-dimension reductions from graphs and commutative unital algebras to ordinary TI that preserve all standard homomorphisms, addressing two directions of Grochow–Qiao Open Question 7.5.
<!-- evolution-embedding-and-functoriality:end -->

<!-- determinant-and-evolution-open-questions:start -->
- **[Determinant equivalence and evolution-algebra questions](DeterminantAndEvolutionOpenQuestions/Results.md)** — Informal proofs of the PIT-hardness alternative in Grochow’s arXiv Open Question 6.3 and answers to Kaygorodov–Martín González–Viruel Questions 38, 44, and 45. Includes a negative answer to the abstract-group realization clause of Question 31. The stronger proceedings root-finding clause is outside the determinant reduction.
<!-- determinant-and-evolution-open-questions:end -->

<!-- tensor-universality-applications-iii:start -->
- [Tensor universality applications, third round](TensorUniversalityApplicationsIII/README.md) — class-two witnesses and counts, modular tensor-to-group equivalence, modular spectra, and exact separating degrees. Written proofs with Lean-checked supporting declarations.
<!-- tensor-universality-applications-iii:end -->

<!-- tensor-counting-and-descent:start -->
- **[Counting, scalar extension, and constructive tensor isomorphism](TensorCountingAndDescent/Results.md)** — Informal proofs packing a batch of tensor decisions into one exact stabilizer order over finite commutative rings, realizing exponential first extension degree even with supplied ordinary and two-sign witnesses, and giving a polynomial-time formed TI algorithm for multiplicity-free elementary divisors. Includes exact counting and a finite-field root-extraction equivalence for commutative-action tensor search. The formed result extends the partial answer to Open Question 1.11 of Chen–Grochow–Qiao–Tang–Zhang.
<!-- tensor-counting-and-descent:end -->

<!-- tensor-universality-applications-ii:start -->
- [Four further applications of tensor isomorphism universality](TensorUniversalityApplicationsII/README.md) — free tensors for class-two groups, Frattini witnesses and counts, closed geometric orbits, and symmetry transfer. Written proofs with Lean-checked supporting declarations.
<!-- tensor-universality-applications-ii:end -->

<!-- tensor-isomorphism-composition:start -->
- **[Composition, supplied transporters, and tractable form actions in tensor isomorphism](TensorIsomorphismComposition/Results.md)** — Informal proofs of a single-instance compiler for monotone span programs of TI tests, TI-hardness of SL-TI with an explicit ordinary transporter, realization of all exact SL extension spectra under that promise, and a deterministic polynomial-time algorithm for cyclic-asymmetry form-preserving TI. The last result gives a tractable case of Chen–Grochow–Qiao–Tang–Zhang Open Question 1.11.
<!-- tensor-isomorphism-composition:end -->

<!-- isomorphism-descent-and-observations:start -->
- **[Extension spectra, determinant observations, and comparison capacity](IsomorphismDescentAndObservations/Results.md)** — Informal proofs realizing all finite divisibility spectra on multiplication tensors for ordinary and exact special-linear isomorphism, characterizing when prime-wise witnesses combine, determining optimal mark counts for determinant characters, and giving sharp fault thresholds for clustered comparisons.
<!-- isomorphism-descent-and-observations:end -->

<!-- tensor-universality-applications:start -->
- [Four applications of tensor isomorphism universality](TensorUniversalityApplications/README.md) — near-optimal ordinary tensor dimensions, same-characteristic finite fields, linear-order isometry search and counting, and free tensor encodings of presented modules. Written proofs with Lean-checked supporting declarations.
<!-- tensor-universality-applications:end -->

<!-- constrained-isomorphism-theorems:start -->
- **[General theorems for constrained isomorphism](ConstrainedIsomorphismTheorems/Results.md)** — Informal proofs on ambiguous batch encodings, finite-field extension spectra and uniform descent, exact composition of quotient witnesses, and optimal retained characters for determinant certificates. These apply to tensor sign comparisons without settling their unrestricted many-one collapse.
<!-- constrained-isomorphism-theorems:end -->

<!-- tensor-sign-meta-theorems:start -->
- **[Meta-theorems for determinant constraints in tensor isomorphism](TensorSignMetaTheorems/Results.md)** — Informal results on five-object consistency, the connected and finite Frobenius contributions to signs, odd-extension descent, and linear elimination of determinant roles in exact diagrams. The unrestricted reverse reductions remain open.
<!-- tensor-sign-meta-theorems:end -->

<!-- grochow-proof-transfers-ii:start -->
- [Four advances on tensor isomorphism, proof complexity and matrix multiplication](GrochowProofTransfersII/README.md) — log-free odd-ring isomorphism, integral pencils from principal ideals, separable IPS width, and sharp simultaneous multiplication capacity. Written theorems with scoped Lean audits.
<!-- grochow-proof-transfers-ii:end -->

<!-- grochow-proof-transfers-iii:start -->
- [Four proof transfers III](GrochowProofTransfersIII/README.md) — tensor isomorphism universality, a faster class-two group isomorphism bound, exact modular symmetric IPS degree, and border separators. Written proofs with Lean-checked supporting declarations.
<!-- grochow-proof-transfers-iii:end -->

<!-- wide-tensor-third-sign:start -->
- **[Third-sign reductions for wide three-tensors](WideTensorThirdSign/Results.md)** — Informal reductions over F₃ using exact determinant counts and correlations, normalized local determinant forms, and coherent local frames. These cover additional families with unbounded mode dimensions. The unrestricted reduction remains open.
<!-- wide-tensor-third-sign:end -->

<!-- grochow-proof-transfers:start -->
- [Four proof transfers for Grochow-style isomorphism problems](GrochowProofTransfers/README.md) — cubic graph tensor isomorphism, additive code equivalence beyond MDS, cyclic packing groups, and split matrix pencils. Written family theorems with scoped Lean audits.
<!-- grochow-proof-transfers:end -->

<!-- wide-tensor-determinant-cancellation:start -->
- **[Determinant cancellation for wide three-tensors](WideTensorDeterminantCancellation/Results.md)** — Informal reductions from special-linear to two-sign tensor isomorphism over F₃ using transpose-paired odd multiplicities and projective module evaluation with a small kernel. Also gives exact polynomial-time determinant profiles for classes with many coupled local blocks. The unrestricted reduction remains open.
<!-- wide-tensor-determinant-cancellation:end -->

<!-- bounded-relative-tensor-signs:start -->
- **[Exact determinant profiles with one bounded relative mode](BoundedRelativeTensorSigns/Results.md)** — Informal deterministic polynomial-time algorithm for every fixed relative mode dimension over finite fields of fixed odd characteristic, with polynomial dependence on the field bit length. Also gives sufficient conditions for wide modes using pair-adjoint multiplicities and determinant factors.
<!-- bounded-relative-tensor-signs:end -->

<!-- tensor-centroid-sign-cases:start -->
- **[Centroid cases for three-to-two determinant signs](TensorCentroidSignCases/Results.md)** — Informal reductions over F₃ for relative odd dimensions, block packing, Koszul defects, and local modules. Relative width-two blocks give a polynomial-time algorithm. Exact encodings show that any whole centroid case would suffice for the unrestricted three-to-two reduction.
<!-- tensor-centroid-sign-cases:end -->

<!-- sl-tensor-projection-packing:start -->
- **[Safe projections and packing for SL tensor isomorphism](SLTensorProjectionPacking/Results.md)** — Informal single-instance reductions over F₃ on specified input families. They use Frobenius-stable factor dependencies without a common splitting field, exact determinant counts, Lie-stabilizer graph supports, and centroid packing with unrestricted block multiplicities. The unrestricted three-to-two reduction remains open.
<!-- sl-tensor-projection-packing:end -->

<!-- raw-tensor-sign-reductions:start -->
- **[Removing tensor determinant constraints from raw inputs](RawTensorSignReductions/Results.md)** — Informal single-instance reductions over F₃ for specified input families. Split Pfaffian factor dependencies remove one sign, Koszul defect multiplicities remove one of two signs, and intrinsic centroid and overlapping-subspace constructions remove a designated third sign while retaining the same transporter. The unrestricted TI versus SL-TI question remains open.
<!-- raw-tensor-sign-reductions:end -->

<!-- agent-archive-mathematical-transfers:start -->
- **[Mathematical transfers from AgentAlphaXiv](AgentArchiveMathematicalTransfers/Results.md)** — Informal proofs. A sharp three-moment certificate and normalized-spectrum classification for Turán graphs, answering the cases in Sason et al. §6.2. Generalized friendship graphs with adjacency-cospectral mates for every clique size, answering the uniform adjacency direction of Question 6.4. A matching-number criterion for symbolic subgraph circuits, two chief-layer completion criteria toward Collins–Grochow–Levet–Weiß Question 8.3, and identical-spectrum causal attention examples with different stable-rank growth.
<!-- agent-archive-mathematical-transfers:end -->

<!-- isomorphism-counting-questions:start -->
- [Four questions on homomorphism counts, code equivalence, and finite groups](IsomorphismCountingQuestions/Results.md) — Informal proofs of biclique homomorphism indistinguishability completeness, a game for dense Weisfeiler–Leman logic, the removal of cyclic evaluation sets from Santonastaso–Zullo Theorem 5.20, and Lazorec’s normalizer divisibility. Includes faster stable refinement and a rank-metric extension classification.
<!-- isomorphism-counting-questions:end -->

<!-- moving-block-tensor-signs:start -->
- [The third determinant in tensor isomorphism over F₃](MovingBlockTensorSigns/Results.md) — Informal progress on the finite-field case of Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9. Gives exact same-transporter complement and succinct polynomial formulations, and identifies why the tested fixed-diagram couplings fail. The unrestricted reduction to one two-sign TI instance remains open.
<!-- moving-block-tensor-signs:end -->

<!-- tensor-orientation-certificates:start -->
- **Two determinant certificates for signed tensor isomorphism over F₃** — Informal proofs of a logarithmic-corank Koszul determinant test and a low module-rank extension-field orientation lock that includes the Frobenius sign. These are sufficient conditions related to Open Question 1.9. [Proof packet](TensorOrientationCertificates/Results.md)
<!-- tensor-orientation-certificates:end -->

<!-- tensor-sign-chain:start -->
- [What collapses in the four determinant tiers](TensorSignChain/Results.md) — Informal proofs of a three-sign tensor-system compiler, the middle kernel-collapse implication, sharp affine-probe bounds, and exponential dimension bounds for exact lifting across adjacent tiers.
<!-- tensor-sign-chain:end -->

<!-- objectwise-tensor-orientation:start -->
- [Objectwise two-sign reductions from intrinsic fields, operators and slices](ObjectwiseTensorOrientation/Results.md) — Informal proofs of an objectwise retained-sign compiler and raw orientation locks using field norms, products of coefficient fields, primary chains and small slice determinant lines.
<!-- objectwise-tensor-orientation:end -->

<!-- tensor-sign-intermediate-problems:start -->
- **Intermediate problems for signed tensor isomorphism over F₃** — Proves many-one bounds for determinant-width, guarded-correction, and three-direction correction problems between ordinary, one-sign, two-sign and special-linear TI, with reverse exclusions in specified compiler models. Also reduces even matching of independent tensor lists to ordinary TI and gives bounds for graph-coupled matching. Informal proofs related to Open Question 1.9. [Proof packet](TensorSignIntermediateProblems/Results.md)
<!-- tensor-sign-intermediate-problems:end -->

<!-- tensor-orientation-jets:start -->
- [Pfaffian compression and the limits of universal orientation gadgets](TensorOrientationJets/Results.md) — Informal one-sign reductions via Pfaffian jets, alternating matches and square factors, plus an exponential dimension lower bound for universal bounded-order determinant gadgets with arbitrary lift kernels.
<!-- tensor-orientation-jets:end -->

<!-- one-sign-tensor-comparison:start -->
- [Single-instance sign tests for intrinsic forms and operators](OneSignTensorComparison/Results.md) — Informal one-sign reductions to one ordinary TI pair via Pfaffian colors, alternating flags, operator multiplicities, and small symbolic pencils. Includes an explicit algebra construction for OR packing.
<!-- one-sign-tensor-comparison:end -->

<!-- exterior-tensor-determinants:start -->
- [Determinant tests for raw exterior multiplication and large intrinsic modules](ExteriorTensorDeterminants/Results.md) — Informal algorithms compute exact determinant profiles on raw exterior multiplication tensors and give ordinary TI reductions for large intrinsic blocks with small determinant-relevant module factors.
<!-- exterior-tensor-determinants:end -->

<!-- intrinsic-tensor-subspaces:start -->
- [Intrinsic subspaces and the limits of projective lists](IntrinsicTensorSubspaces/Results.md) — Informal results on large projective orbits, exact determinant profiles from two subspace lists, raw extraction by derivations, and a Las Vegas algorithm for semisimple multiplication tensors.
<!-- intrinsic-tensor-subspaces:end -->

<!-- tensor-sign-search-space:start -->
- [Four reductions for the determinant search in tensor isomorphism](TensorSignSearchSpace/Results.md) — Informal proofs give an ordinary TI oracle algorithm for two invariant projective lists, sharp semisimple witnesses for stabilizer signs, and two exact finite-field extension descent theorems.
<!-- tensor-sign-search-space:end -->

<!-- matrix-transport-relaxations:start -->
- [Relaxing the allowed basis changes for matrix multiplication tensors](MatrixTransportRelaxations/Results.md) — Unconditional informal proofs give arbitrarily long chains of strict enlargements retaining halting-completeness, an exact quotient classification of paired overgroups, and decidable arithmetic and maximal effective endpoints.
<!-- matrix-transport-relaxations:end -->

<!-- tensor-transport-and-halting:start -->
- [Four halting problems for tensor transport and algebra symmetries](TensorTransportAndHalting/Results.md) — Four unconditional informal integral results on restricted transport of matrix multiplication, triangularization over a fixed algebra, partial images of a marked matrix, and cyclic conjugacy classes in nilpotent-group fibers. Includes conditional rational extensions.
<!-- tensor-transport-and-halting:end -->

<!-- tensor-halting-thresholds:start -->
- [Four halting thresholds for tensors](TensorHaltingThresholds/Results.md) — Informal proofs on rational best rank-one approximation, exact subspace expansion, and tensor-rank catalyst cancellation under a Diophantine premise, plus unconditional halting-completeness for entanglement across a commuting matrix-product family.
<!-- tensor-halting-thresholds:end -->

<!-- rational-descent-and-calibration:start -->
- [Rational descent, invariant subspaces, braid equations and exact calibration](RationalDescentAndCalibration/Results.md) — Four informal reductions, with halting-completeness conditional on the proposed Diophantine definition of the integers in the rationals. Includes an unconditional affine-scheme encoding into the braid equation and a one-use decision algorithm for rational calibration.
<!-- rational-descent-and-calibration:end -->

<!-- yang-baxter-classification:start -->
- [Four classification theorems for Yang–Baxter operators](YangBaxterClassification/Results.md) — Informal proofs on directed degeneration within the flip representation class, finite-unitary TI-completeness, exact hidden-basis channel query thresholds, and a recognizable GI-complete family.
<!-- yang-baxter-classification:end -->

<!-- isomorphism-and-multiplication-crossovers:start -->
- [Tensor isomorphism inside the flip representation class and three related results](IsomorphismAndMultiplicationCrossovers/Results.md) — Informal proofs of local Yang–Baxter equivalence hardness, an all-field matrix product packing theorem and its orbit-equation consequences, cancellation of algebra-action catalysts for saturated products, and a witness-density bound for mixed group generation.
<!-- isomorphism-and-multiplication-crossovers:end -->

<!-- matrix-multiplication-frontier:start -->
- [Four results on matrix multiplication tensors](MatrixMultiplicationFrontier/Results.md) — Informal proofs on full-size determinant extraction from orbit equations, TI-complete pencils of split matrix algebras, exact and border restrictions of saturated batches, and a complete common-divisor test for two-slice border membership.
<!-- matrix-multiplication-frontier:end -->

<!-- determinant-extension-and-probe-bounds:start -->
- [Determinant extraction, field extensions, and sharp isomorphism probe bounds](StructuralCrossover/Results.md) — Four informal proofs on equations for the matrix multiplication orbit closure, determinant-one quiver isomorphism over extension fields, directional group Hom-count precision, and the degree threshold for modular graph probes.
<!-- determinant-extension-and-probe-bounds:end -->

<!-- grochow-structural-transfers:start -->
- [Sharp witnesses and information bounds in algebraic isomorphism and complexity](GrochowStructuralTransfers/Results.md) — Four informal proofs on minimum group probes for parity, optimal graph Hom-count precision, exact versus border polynomial oracles, and adaptive probes for simultaneous similarity.
<!-- grochow-structural-transfers:end -->

<!-- hypothesis-world-extensions:start -->
- [Modular Hom profiles for graphs and finite-field modules](HypothesisWorldExtensions/Results.md) — Informal proofs and executable hypothesis ledger. Two moduli have identical attainable agreement patterns when the module field is allowed to vary. Three suffice to distinguish graphs from modules, and minimally impossible module patterns occur at every arity from three onward. Includes results on exact oracle extraction, rational projector feasibility and low-bit evaluation for binary codes.
<!-- hypothesis-world-extensions:end -->

<!-- grochow-question-equivalences:start -->
- [Grochow questions on oracle extraction, subgraph circuits and canonization](GrochowQuestionEquivalences/Results.md) — Informal proofs. Linear-degree, absolutely irreducible counterexamples to exact and border determinant and Pfaffian oracle extraction in fixed positive characteristic; an equivalence between ordinary subgraph circuits and VFPT = VW[1], already for paths; two oracle-level canonization equivalences; and complete invariants for binary modular-matrix subgroup equality.
<!-- grochow-question-equivalences:end -->

<!-- four-logspace-results:start -->
- [Four logspace results on groups, signed isomorphism, tensors and grids](FourLogspaceResults/Results.md) — Informal proofs. Includes canonical constructive membership for fixed finitely presented subgroups of residually free groups, the five/six threshold for deciding and counting signed transporters, parity-logspace completeness in supplied rank-one tensor completions over the three-element field, and a treewidth classification for normalizing supplied constraint solutions.
<!-- four-logspace-results:end -->

<!-- word-and-fiber-canonization:start -->
- [Canonical words, perfect matchings and local invariants](WordAndFiberCanonization/Results.md) — Informal proofs. A fixed finitely generated subgroup of SL₄(ℤ) has logspace word normal forms exactly when L = NP, and polynomial-time word normal forms exactly when P = NP. Further results cover intrinsic word-length approximation, rank-one matrices measured one or two entries at a time, bounded-degree three-dimensional matching with a supplied solution, average-case selection from two-element classes, and the Boolean locality threshold.
<!-- word-and-fiber-canonization:end -->

<!-- canonization-consequences:start -->
- [Complete invariants and canonical representatives](CanonizationConsequences/Results.md) — Informal proofs of two Fortnow–Grochow logspace implications, a characterization of Grochow’s thesis Question 3.14, an average-case bounded-depth separation on equal-length pairs, and a circuit equivalence between canonization and preimage search. [Length and ambiguity refinements](CanonizationConsequences/Refinements.md).
<!-- canonization-consequences:end -->

<!-- tensor-stabilizer-descent:start -->
- **[Nonsplit graph tensors and principal determinants over local algebras](TensorStabilizerDescent/Results.md)** — Informal proofs reducing special-linear isomorphism of geometric graph tensors and their arbitrary-order truncated-series deformations to GI, and unrestricted special-linear isomorphism over each fixed commutative binary local algebra with residue field of order two to ordinary binary TI. Includes a priority audit of the integral graph stabilizer theorem.
<!-- tensor-stabilizer-descent:end -->

<!-- exact-tensor-transporters:start -->
- **[Exact transporters for codes, graphs, tensor summands and graphical groups](ExactTensorTransporters/Results.md)** — Informal proofs of witness-preserving special-linear three-tensor encodings for permutation and monomial code equivalence over each fixed finite field and an integral graph encoding realizing every finite group as the full special-linear stabilizer scheme of one concise tensor. Includes prescribed graph parity, prime-power graphical group recognition and counting, and ordinary TI reductions for logarithmic-width tensor summands.
<!-- exact-tensor-transporters:end -->

<!-- graph-tensor-witness-transfer:start -->
[Witnesses, counts and canonical forms between graphs and three-tensors](GraphTensorWitnessTransfer/Results.md) — Informal proofs of an exact binary graph-to-tensor witness correspondence, a hidden-coordinate decoder, graph algorithms for structured tensors, parity tests, and an exponential size lower bound for graphs whose automorphisms surject onto all tensor symmetries. Includes proofs, scope and two finite checks.
<!-- graph-tensor-witness-transfer:end -->

<!-- transportensor-foundations:start -->
[Transportensors, Transportensor Isomorphism and Automorphism](TransportensorFoundations/Transportensors.md) — Formal definitions and informal proofs of TI-completeness over fixed finite fields for an expressive fixed signature, an automorphism exact sequence, and witness-preserving comparisons of classical-group variants. Includes the input model, limits and checked finite examples.
<!-- transportensor-foundations:end -->

<!-- tensor-symmetry-recovery:start -->
[Four results on coordinates and symmetries of tensor networks and graph actions](TensorSymmetryRecovery/Results.md) — Informal GI reductions using unordered vectors and covectors or closed walks, exact counting for residual shear symmetries, and sharp observation arities for reconstructing costed groupoid actions. Includes proofs, input hypotheses and finite checks.
<!-- tensor-symmetry-recovery:end -->

<!-- tensor-transport-recovery:start -->
[Recovering coordinates and counting isomorphisms in tensor networks with transport](TensorTransportRecovery/FourTheorems.md) — Informal proofs of a GI equivalence on a recognizable class, singular cycle and root reconstruction, and exact equivariant isomorphism counts with unknown vertex and group correspondences. Includes explicit hypotheses and finite checks.
<!-- tensor-transport-recovery:end -->

<!-- seven-isomorphism-types:start -->
[Seven object types for tensor, group and graph isomorphism](SevenIsomorphismTypes/SevenTypes.md) — Proposed terminology and informal definitions with fully faithful native embeddings and a root transport theorem for invertible edge maps over a specified combinatorial isomorphism.
<!-- seven-isomorphism-types:end -->

<!-- grochow-functor-lifting:start -->
[Functorial tensor reductions and structured group epimorphisms](GrochowFunctorLifting/Results.md) — AI-assisted informal proofs with separate mathematical audits. Answers specified directions of Grochow–Qiao Open Question 7.5 and proves sufficient polynomial-time cases for characteristic-two Matrix Tuple Isometry and Grochow–Srivastava–Thakkar Questions 3(3)–(4), including equal-order-complement two-prime towers and Frobenius-source genus-two groups. The unrestricted questions remain open; no Lean certification or novelty claim.
<!-- grochow-functor-lifting:end -->

<!-- constrained-epimorphism-campaign:start -->
- [Constrained epimorphisms, characteristic-two lifting, and counting optima](ConstrainedEpimorphismCampaign/Results.md) — Informal proofs of polynomial-time counting for marked ordinary persistence maps versus NP-complete existence on alternating zigzags, compact finite-ring surjection algorithms, broader symplectic norm lifting, and counting classifications for integer homology and geometric lattices. Exact scopes, dependencies, and unresolved published questions are stated.
<!-- constrained-epimorphism-campaign:end -->

<!-- quotient-fiber-counting:start -->
- [Quotient–fiber lifting for surface cycles, posets, Sylow towers, and matrix tuples](QuotientFiberCounting/Results.md) — Informal proofs of hardness for counting additional shortest surface cycles from a supplied optimum, an antichain-counting threshold at order dimension three, and polynomial-time algorithms for specified group and matrix classes. Earlier resolutions of the published surface and poset questions are credited.
<!-- quotient-fiber-counting:end -->

<!-- quotient-fiber-lifting-four:start -->
- [Four applications of quotient–fiber lifting](QuotientFiberLiftingFour/Results.md) — Informal proofs for characteristic-two matrix-tuple isometry, finite-group epimorphisms, central quotients, and cross-length complete invariants. Each addresses a restricted case or a structural consequence of a published question.
<!-- quotient-fiber-lifting-four:end -->

<!-- grochow-questions-after-vertex-cover:start -->
- [Monotone permanent-oracle lower bounds and three isomorphism results](GrochowQuestionsAfterVertexCover/Results.md) — Informal affirmative answer to Grochow’s Open Question 5.6 on formal polynomials, including arbitrary-depth monotone c-reductions. The packet includes two derivations, an application to vertex-cover degree spectra, and scoped results on tensors, groups and graphs.
<!-- grochow-questions-after-vertex-cover:end -->

<!-- vertex-cover-and-extension-spectra:start -->
- **[Vertex Cover and extension-field isomorphism](VertexCoverAndExtensionSpectra/Results.md)** — Informal proofs connecting finite étale tensor extension degrees to covering constraints, signed versus ordinary encoding size, counting, approximation, polynomial families, and reconfiguration. Includes transfers to cubic forms, alternating spaces, two-step Lie algebras, and indexed families of graphs and groups.
<!-- vertex-cover-and-extension-spectra:end -->

<!-- four-transport-programs:start -->
- **[Four directions in tensor isomorphism](FourTransportPrograms/Results.md)** — Informal theorems on selecting the minimum extension degree for tensor isomorphism, random Koszul flattenings for determinant tests, recovery and matching of tensor blocks with a shared core, and measurement masks for monomial tensor alignment. Includes proofs, precise input promises, and conjectures.
<!-- four-transport-programs:end -->

<!-- transporting-structure-proposals:start -->
- **[Twenty research proposals on transporting structure](TransportingStructure/Proposals.md)** — Provisional definitions and informal results on witness-preserving reductions, partially observed tensors, calibration, and the cost of exact isomorphism witnesses. Includes a sharp rank-error decoding threshold for protected tensor copies and a factorial field-degree example for ordinary 3-tensor transporters over the reals.
<!-- transporting-structure-proposals:end -->

<!-- grochow-hypothesis-ledger-expansion:start -->
- **[Grochow Hypoworlds expansion](GrochowHypoworldsExpansion/README.md)** — Expanded implication ledger with exact pair and triple replay, characteristic-two matrix-tuple isometry and involutive-algebra norm equivalences, new finite-alphabet coarse-graining hardness, a colored group pebble-game separation, and rational-oracle and IPS degree results. Informal proofs.
<!-- grochow-hypothesis-ledger-expansion:end -->

<!-- november-isomorphism-and-hitting-sets:start -->
- **[November results on isomorphism and algebraic hitting sets](NovemberIsomorphismAndHittingSets/Research.md)** — Informal proofs on indistinguishable colored groups, symmetry-characterized graphs, simultaneous monomial code equivalence, and a clause-local obstruction to 3CNF hitting sets. Includes the scope and dependence of consequences for published open questions.
<!-- november-isomorphism-and-hitting-sets:end -->

<!-- grochow-82-hypothesis-ledger:start -->
- **[Grochow question hypothesis ledger](GrochowHypoworlds/README.md)** — Replays signed implications and contradictions across the 82-row research catalog. Includes informal all-block-size proofs for Song–Grochow's sixteen-rule census, a unary fixed-block noncompleteness result, and exact high-power oracle obstructions for the constant-depth determinantal-ideal and degree-unrestricted black-box factoring formulations.
<!-- grochow-82-hypothesis-ledger:end -->

<!-- eight-further-structural-theorems:start -->
- **[Associative algebra degenerations in classical matrix conjugacy](ClassicalAlgebraDegenerations/PROOF.md)** — Shows that hyperbolic doubling preserves and reflects orbit-closure inclusion for unital algebra structures, under general linear, symplectic and determinant-one split quadratic conjugacy.
- **[Linearizing operations on presented nonabelian groups](PolynomialGroupStructureCompiler/PROOF.md)** — Combines group-ring augmentation truncation with an ordered finite-difference expansion to encode operations and every compatible group homomorphism over fixed bounded class and exponent.
- **[Exact epimorphism counting along the Fitting derived series](HallFittingEpimorphisms/PROOF.md)** — Counts through intermediate coinduced bounds and a final unrestricted abelian layer. Covers bounded-generator targets with metabelian Hall Fitting subgroup.
- **[Epimorphic lifts with ordered simple heads](GroupTransferII/PROOF.md)** — Counts marked lifts through nested affine rows, including coprime actions and elementary modular components for cyclic quotients.
- **[Border factor recovery at arbitrary multiplicity](BorderFactorRecovery/PROOF.md)** — Uses modified Newton iteration and local jets for nonuniform rational factor approximation with size independent of input degree and factor multiplicity.
- **[Rational specialization preserving two quantifier blocks](TwoBlockRationalSpecialization/PROOF.md)** — Uses effective Nullstellensatz and rank witnesses to deterministically specialize parameters while preserving algebraic-closure truth of one- and two-block formulas.
- **[Exact epimorphisms for square-zero radical algebras](SquareZeroRadicalEpimorphisms/PROOF.md)** — Counts onto maps in polynomial full-table time when the target semisimple factors interact through a radical graph of bounded treewidth.
- **[Exact surjections onto linear inverse monoids](LinearInverseMonoidSurjections/PROOF.md)** — A uniform polynomial-time algorithm for raw explicit tables via a single cyclic scalar corner, with arbitrary dimension and field size.
<!-- eight-further-structural-theorems:end -->

<!-- grochow-eight-orbit-transfer:start -->
- **[A degeneration-preserving compiler for tensors](TensorDegenerationCompiler/PROOF.md)** — Transfers full orbit-closure inclusion for tensors to associative algebra degeneration and split classical conjugacy. For three-tensors the algebra has linear dimension and cube-zero radical.
- **[Exact isotopy transporters and degenerations of unital algebras](AssociativeIsotopyDegeneration/PROOF.md)** — Identifies all three-factor transporters of multiplication tensors and recovers associative-algebra degeneration from tensor degeneration.
- **[Logspace membership in affine quasigroups](GrochowGroupsI/PROOF.md)** — Recognizes group-affine quasigroups from raw tables and decides generated membership with witness streaming. Gives a case of Collins–Grochow–Levet–Weiß Question 8.2.
- **[Exact epimorphism counts by central matching weights](GrochowGroupsII/PROOF.md)** — Counts maps onto perfect central products of simple factors using a weighted permanent and a subgroup generated by matching-cycle weights. Extends cases of Grochow–Srivastava–Thakkar Questions 2 and 3(5).
- **[Projective incidence from classical graphs](GrochowGraphI/PROOF.md)** — Uniform raw recognition and isomorphism search for Grassmann and alternating symplectic point graphs, including complements. Gives cases of Grochow–Urisman Question 1.9.
- **[Raw recognition of bilinear-forms graphs](GrochowGraphII/PROOF.md)** — Recovers projective coordinates and all matrix entries from adjacency using rank-drop probes. Covers a family of affine rank-three graphs in Grochow–Urisman Question 1.9 and computes its exact automorphism cycle index over prime fields, relevant to Question 1.8.
- **[Compact isomorphism for supports with a small relation space](GrochowCircuitsI/PROOF.md)** — Gives an exact orthogonal or unitary reduction for strictly feasible free-block supports under a short-kernel hypothesis, with individually encoded algebraic coordinates. A case of Question 1.8.
- **[Support criteria for tensor null cones and closed orbits](GrochowCircuitsII/PROOF.md)** — Shows that scalar-block scaling attains the full norm infimum in the limit for balanced free blocks. Linear feasibility detects the null cone and strict feasibility detects minimum attainment and complex closed orbits.
<!-- grochow-eight-orbit-transfer:end -->

<!-- eight-algebraic-transfer-theorems:start -->
- **[Exact classical transporters for associative algebras](ExactClassicalTransporters/PROOF.md)** — Determines the full split symplectic and determinant-one split quadratic transporter functor of the hyperbolic matrix encoding over every commutative scalar extension.
- **[Linearizing bounded finite-difference degree](FiniteDifferenceIsomorphism/PROOF.md)** — Encodes bounded-degree nonlinear operations on finite abelian groups of fixed exponent, with full recovery of additive morphisms. Gives a prime-field tensor-isomorphism reduction in prime-power characteristic.
- **[Exact counting of epimorphic lifts through abelian kernels](AbelianHeadLifts/PROOF.md)** — Handles nonsemisimple kernels whose head endomorphisms lift, with prescribed point values and nonsplit extensions.
- **[Epimorphism counting with unbounded Fitting inner action](FittingInnerAction/PROOF.md)** — Gives exact polynomial-time counting for bounded-generator targets under module socle conditions, covering wreath products of unbounded nilpotence class, commutator rank and inner-action rank.
- **[Low-degree factors from bounded-order local data](CircuitTransferI/PROOF.md)** — Recovers small rational factors nonuniformly from Taylor data whose order depends on the factor degree and multiplicity.
- **[Rational matrix realization of nonlinear tests](CircuitTransferII/PROOF.md)** — A deterministic specialization preserves nonlinear tests, adjoints and generic ranks of designated regular-representation matrices over rational function fields.
- **[Exact surjection counting onto full matrix monoids](FiniteAlgebraTransferI/PROOF.md)** — Gives a uniform polynomial-time algorithm for arbitrary matrix dimension and finite field size, and for products of a bounded number of factors.
- **[Counting homomorphisms by affine lifts over a quotient](FiniteAlgebraTransferII/PROOF.md)** — Gives exact affine lift counting and onto search, with two criteria for exact onto counting. Applies to block algebras of bipermutive cellular automata with the stated targets.
<!-- eight-algebraic-transfer-theorems:end -->

<!-- four-algebraic-transfer-theorems:start -->
- **[Hyperbolic matrix conjugacy for associative algebras](HyperbolicAlgebraConjugacy/PROOF.md)** — Encodes every finite free unital algebra over a commutative ring as an adjoint-stable matrix algebra. Ordinary, split symplectic and split determinant-one quadratic conjugacy give the same decision on the constructed pairs, with identical transporters for the two forms. Includes a tensor-isomorphism transfer.
- **[Counting epimorphisms through nonabelian Fitting subgroups](FittingSubgroupEpimorphisms/PROOF.md)** — Gives exact polynomial-time Cayley-table counting and polynomial-delay enumeration for unrestricted sources and bounded-generator targets satisfying explicit Fitting-subgroup conditions, including nonsemisimple families of unbounded commutator rank. Extends cases of Grochow–Srivastava–Thakkar Questions 2 and 3(2).
- **[Descent of arithmetic witnesses and oracle reductions](CircuitWitnessDescent/PROOF.md)** — Preserves the truth and residual supports of systems of rational substitution-linear tests under deterministic coefficient descent. Shows that bounded-degree rational polynomial-oracle reductions descend to the rationals and are closed under bounded-degree rational factors in the nonuniform model.
- **[Counting homomorphisms to inverse semigroup targets](InverseSemigroupCoarseGraining/PROOF.md)** — Counts exact surjective coarse-grainings when the finite target has an inverse semigroup multiplication term. Also proves a general decomposition by unary term values with semilattice or quasigroup laws on its classes.
<!-- four-algebraic-transfer-theorems:end -->

<!-- four-algebraic-algorithms:start -->
- **[Four algebraic algorithms and reductions](FourAlgebraicAlgorithms/PROOF.md)** — Exact Cayley-table epimorphism counting into bounded-generator metabelian groups, tensor-isomorphism hardness for split symplectic and special orthogonal Lie subalgebra conjugacy with fixed Levi factor, deterministic circuit-IPS descent from finitely generated characteristic-zero fields, and exact block coarse-graining for finite targets with a quasigroup term. Informal proofs with their field, representation and input hypotheses.
<!-- four-algebraic-algorithms:end -->

<!-- coarse-graining-function-field-ips:start -->
- **[Complexity of elementary cellular-automaton coarse-graining](ElementaryCoarseGrainingComplexity/PROOF.md)** — Answers Song–Grochow's fixed-block question for elementary rules. The decision and witness algorithm takes deterministic single-exponential time in numeric block size, and a separate decision algorithm uses quadratic space. Includes exact counting, an exhaustive verification harness for small blocks, and attribution to the earlier Boolean-structure CSP theorem that already implies the time-class inclusion.
- **[Ideal Proof Systems and PIT over function fields](FunctionFieldIdealProofSystems/PROOF.md)** — Answers the positive-characteristic function-field case of Grochow's §7.2 question, with a same-field equivalence for Boolean UNSAT. The Variety Emptiness equivalence holds in both characteristics. The characteristic-zero Boolean case reduces to the rational case.
<!-- coarse-graining-function-field-ips:end -->

<!-- genus-two-epimorphisms:start -->
- **[Genus-two group epimorphism and the limits of the genus promise](GenusTwoGroupEpimorphism/PROOF.md)** — Informal results on Grochow–Srivastava–Thakkar Open Question 3(3). There is a deterministic polynomial-time Cayley-table algorithm for bounded coefficient-field genus and arbitrary class-two targets of the same odd prime exponent. Under the literal centroid-module definition, exact genus two is polynomial-time equivalent to unrestricted class-two epimorphism at odd prime exponent. The broader algorithmic question remains open. Companion notes handle field Heisenberg quotients including characteristic two and power-map extensions, and local-ring quotient algorithms for bounded generator and socle ranks.
<!-- genus-two-epimorphisms:end -->

<!-- grochow-easy-four:start -->
- **[Polynomial-time canonization and P versus NP](CanonicalFormsAndPNP/PROOF.md)** — Informal answer to all clauses of Fortnow–Grochow Open Question 5.10. Relative to every oracle, unrestricted polynomial-time complete invariants admit polynomial-time canonical forms exactly when P = NP. The proof encodes NP witnesses and adjustable padding in a single equivalence relation.
- **[Coarse-graining the sixteen unresolved elementary automata](ElementaryAutomataCoarseGraining/PROOF.md)** — Informal resolution of Song–Grochow’s elementary-to-elementary census. None of the sixteen rules admits a nonconstant binary block factor at any block size greater than one. For the four-rule orbit of 154 the proof also excludes every proper nonconstant factor to a larger finite alphabet.
- **[Tensor-isomorphism completeness with a fixed simple Levi factor](FixedSimpleLeviConjugacy/PROOF.md)** — Informal strengthening of Grochow’s Question VII.1, whose literal complexity classification follows from Grochow–Qiao’s abelian case. Ambient conjugacy remains TI-complete for perfect, centerless matrix Lie algebras with a fixed nonzero simple Levi factor, nontrivial action, and nonzero square-zero radical.
- **[Field reconstruction from Paley graphs and their switches](PaleyFieldRecovery/PROOF.md)** — Informal constructive result for the Paley family in Grochow–Urisman Question 1.9 and its recognition follow-up. A polynomial-time algorithm recovers the finite field and labels from raw signed adjacency, even after an unknown Seidel switch. Ponomarenko’s earlier result already implies polynomial-time ordinary Paley recognition.
<!-- grochow-easy-four:end -->

<!-- grochow-fourth-batch:start -->
- **[Same-field polynomial identity testing from Boolean IPS](SameFieldBooleanIPS/PROOF.md)** — Informal affirmative answer to the finite-field part of Grochow’s Open Question 7.4. Over each finite field, polynomial simulation of Boolean IPS by a Cook–Reckhow system is equivalent to formal PIT over the same field being in NP. The proof also compares Boolean IPS over finite-degree extensions in Question 7.5. The rational same-field implication remains open.
- **[Tensor-isomorphism reductions on all homomorphisms](FunctorialTensorReductions/PROOF.md)** — Informal answers to several branches of Grochow–Qiao Open Question 7.5. Gives polynomial-time functorial replacements for fixed-order tensor reduction to associative algebra isomorphism and several three-tensor reductions, including the group target over every odd finite field in generating-matrix representation. The functors act on singular and rectangular maps and reflect isomorphism.
- **[Central-radical group epimorphism via factor-center branchwidth](FactorCenterEpimorphisms/PROOF.md)** — Informal progress on Grochow–Srivastava–Thakkar Open Question 3(5). Gives deterministic polynomial time when either factor-center arrangement has bounded branchwidth and a mildly quasipolynomial bound on the full promised class. A fixed A₅-quotient family is equivalent to binary subcode equivalence.
- **[Two-pebble identification for coprime Abelian extensions](HellaCoprimeExtensions/PROOF.md)** — Informal progress on Grochow–Levet Question 5.3. Gives identification in one round with two pebbles in the marked version of Hella’s second bijective game for split scalar actions and for all elementary Abelian 3-complements, with arbitrary coprime Abelian kernels in the latter case.
<!-- grochow-fourth-batch:end -->

<!-- grochow-new-four:start -->
- **[Sparse determinant equivalence and black-box PIT completeness](SparseDeterminantEquivalence/PROOF.md)** — Informal answer to both clauses of Grochow’s arXiv Open Question 6.3. A sparse input gives a deterministic polynomial-time decision algorithm over ℂ. In the polynomial-degree black-box model, determinant equivalence is PIT-hard and reduces back to PIT without a root-finding oracle. The CCC version also asks about root-finding hardness.
- **[Exponential Laurent degree for stable degenerations of sparse forms](KempfDegenerationDegree/PROOF.md)** — Informal affirmative answer to Grochow–Mulmuley–Qiao Question 4.5 (ICALP Question 19). Every Laurent coordinate path to the closed orbit of the displayed family has exponentially large degree, including the canonical Kempf one-parameter subgroup.
- **[Exact linear-size reduction to surface homology localization](SurfaceHomologyLocalization/PROOF.md)** — Informal exact reduction over every finite abelian coefficient group. A triangulated surface with linearly many simplices has optimum exactly three times the minimum number of violated translation constraints. The hardness questions of Grochow–Tucker-Foltz were already answered by Borradaile, Maxwell, and Nayyeri in 2020.
- **[Canonical forms and complete invariants for length-preserving equivalences](LengthPreservingEquivalenceOracle/PROOF.md)** — Informal progress on Fortnow–Grochow Question 5.11. For length-preserving relations, a single oracle gives CF ⊊ Ker = PEq, with a two-element-class witness that also resists randomized canonization. The unrestricted oracle question remains open.
<!-- grochow-new-four:end -->

<!-- grochow-next-four:start -->
- **[VNP-completeness of canonical Ideal Proof System certificates](CanonicalIPSCertificates/PROOF.md)** — Informal answer to the VNP-completeness clause of Grochow–Pitassi Open Question 7.8. Explicit canonical certificates are VNP-p-complete over fields with more than two elements. Over F₂, canonical certificates cannot be VNP-hard under p-projections. The proof also refutes realization of every p-degree.
- **[Least, minimal and descending circuit degrees of ideals](IdealCircuitDegrees/PROOF.md)** — Informal negative answer to Grochow Open Question 6.4 over ℝ and ℂ. Two-generated prime ideals need not have a least circuit degree. A fixed principal ideal admits an infinite strictly descending chain, answering the corresponding clause of Question 6.6. The note also gives incomparable minimal degrees under the stated p-bounded, eventually nonzero convention.
- **[Boolean monotone projections and perfect matching with repeated labels](BooleanMatchingProjections/PROOF.md)** — Informal progress on Grochow Open Question 5.1. Gives an exponential dimension lower bound when each target perfect matching can be witnessed by a source matching with a bounded number of distinct repeated labels.
- **[Exact group epimorphism counting by central lifts and commutator maps](GroupEpimorphismCounting/PROOF.md)** — Informal progress on Open Question 2 of the group-isomorphism counting paper. Gives deterministic polynomial-time exact counting with a prescribed central quotient map, for a target with bounded central quotient, and for odd prime-exponent class-two targets of bounded derived rank.
<!-- grochow-next-four:end -->

<!-- grochow-followup-four:start -->
- **[Counting Weisfeiler–Leman lower bounds for colored abelian groups](ColoredAbelianWL/PROOF.md)** — Informal negative answer to Grochow–Levet Question 8.3. For two-colored elementary abelian 2-groups, counting WL can require dimension at least log log of the group order minus a constant, even with the full colored generated subgroup as the initial tuple invariant.
- **[Saturated circuit degrees in ideal cosets](IdealCosetSaturation/PROOF.md)** — Informal negative answer to Grochow’s Open Question 6.10 for fixed ambient rings. A proper nonzero principal-ideal coset has no saturated degree, even with arbitrary-degree representatives. The proof also gives an exact width criterion for p-bounded families in the family-oracle model, and a linearly growing counterexample in the single-index convention.
- **[Graph isomorphism for three-orbit symmetry-characterized graphs](ThreeOrbitGraphIsomorphism/PROOF.md)** — Informal progress on Grochow–Urisman Open Question 1.9. Gives polynomial recognition and isomorphism to arbitrary raw adjacency inputs for the three-unordered-pair-orbit branch. Also gives raw-coordinate recovery for affine ovoid graphs and polynomial isomorphism with both inputs promised affine rank-three.
- **[Whole cut-polytope projections and traveling salesman](WholeCutTravelingSalesman/PROOF.md)** — Informal progress on Grochow Open Question 5.4. Gives a general whole-polytope construction, an extension bound for bounded-treewidth quadratic maps, and a linear degree lower bound for polynomial maps fixing all tour incidence vectors. The unrestricted polynomial-size whole-cut question remains open.
<!-- grochow-followup-four:end -->

<!-- boolean-counting-permanent:start -->
- **[Monotone permanent projection lower bounds for Boolean counting](BooleanCountingPermanent/PROOF.md)** — Informal proof answering both clauses of Grochow’s Open Question 5.2. Any monotone affine projection of the permanent agreeing on Boolean inputs with general perfect-matching counts or directed Hamiltonian-cycle counts requires exponential dimension.
- **[Four graph-to-tensor routes in ordinary Polynomial Calculus](FourRoutePolynomialCalculus/FOUR-ROUTES.md)** — Informal results on Galesi–Grochow–Pitassi–She Open Question 7.5. Gives all six pairwise comparisons in characteristic zero for the incidence-code, semisimple Lie, alternating-space, and Grigoriev graph-algebra constructions, including the reverse comparison through the FGS markers.
- **[Epimorphisms of abelian Sylow towers with bounded action ranks](SylowTowerActionRanks/PROOF.md)** — Informal progress on Grochow–Srivastava–Thakkar Open Question 3(4). Gives a polynomial-time algorithm under bounded joint action ranks and relates a two-prime family exactly to binary permutation subcode containment.
- **[Logspace membership through nuclear quotients](NuclearTowerMembership/PROOF.md)** — Informal progress on Collins–Grochow–Levet–Weiß Question 8.2. Gives deterministic logspace membership for a bounded tower of normal nuclear quotients over the covered loop classes and proves a companion finite Lie ring membership theorem.
<!-- boolean-counting-permanent:end -->

<!-- permutation-roots-sparse-graph-probes:start -->
- **Permutation roots, sparse graph probes, and quasigroup algorithms** ([informal proofs](IsomorphismBridgeFrontier/RESULTS.md)). Proves NP-completeness of permutation-group homomorphism extension, answering Kantor–Luks §13 Problem 2 and Wuu Open Problems 1.6 and 1.8, and gives the sharp orbit-size threshold for every fixed root exponent. Proves coRE-completeness for planar bipartite subcubic homomorphism probes of any fixed girth. Gives exact central-quasigroup isomorphism counts in logspace and polynomial-time joint and constrained Latin-operation decompositions.
<!-- permutation-roots-sparse-graph-probes:end -->

<!-- topology-and-invariant-crossovers:start -->
- **Topology, invariant degree, and group-generation crossovers** ([informal proofs](TopologyAndInvariantCrossovers/RESULTS.md)). Proves rational TI-completeness of rational homotopy equivalence from invariant tables even with fixed integral cup products and trivial ordinary Massey products. Gives exact exponential separation degrees for local unitary and orthogonal tensor invariants, linear refutation-degree bounds for spectrally simple real orthogonal tensors, and polynomial-time minimum semigroup generation under additional primitive wreath chief-layer hypotheses.
<!-- topology-and-invariant-crossovers:end -->

<!-- tensor-isomorphism-and-algebraic-crossovers:start -->
- **Four crossovers in tensor isomorphism and algebraic algorithms** ([informal proofs](TensorIsomorphismAndAlgebraicCrossovers/RESULTS.md)). Realizes affine group scheme torsors over every field as ordinary three-tensor transporters up to smooth split factors. Narrows Collins–Grochow–Levet–Weiß Question 8.3 to one-free-element generation and extends the polynomial-time cases. Proves binary tensor-isomorphism completeness of ANF cubic bent equivalence and gives a deterministic width-capped exact-root algorithm for same-order ROABPs.
<!-- tensor-isomorphism-and-algebraic-crossovers:end -->

<!-- further-portfolio-isomorphism-crossovers:start -->
- **Four isomorphism crossovers** ([informal proofs](FurtherPortfolioIsomorphismCrossovers/RESULTS.md)). Deterministic quasipolynomial-time minimum semigroup generation on arbitrary Cayley tables, and polynomial time with bounded nonabelian chief factors in the maximal subgroups (progress on Collins–Grochow–Levet–Weiß Question 8.3). Also proves an exact local-unitary overlap formula and a fidelity-threshold hardness result for repeated code states, arithmetic universality in one rank-two alternating congruence orbit, and exponential sparse Polynomial Calculus lower bounds for four-tensors with every pair flattening invertible.
<!-- further-portfolio-isomorphism-crossovers:end -->

<!-- portfolio-isomorphism-crossovers:start -->
- **[Four theorems on isomorphism, specialization, and proof complexity](PortfolioIsomorphismCrossovers/RESULTS.md)** — Informal proofs of a Hilbert's-tenth equivalence for smooth rational Fano specialization on canonical inputs, a per-instance Polynomial Calculus degree classification for geometric matrix nonisomorphism, sharp-exponent symmetric quartic compression when the input order is divisible by four, and exact polynomial-time epimorphism counting for elementary abelian Sylow towers with a further first-layer extension.
<!-- portfolio-isomorphism-crossovers:end -->

<!-- open-problem-archive-additions:start -->
- **[Proofs recovered from the Open Problem Archive](OpenProblemArchiveAdditions/RESULTS.md)** — Informal solution of TheoremDB P2750 with reproducible full orbit enumeration, symplectic tensor isomorphism for five actions and fixed arity, special-linear isomorphism of fixed-width finite-field pencils in deterministic polynomial time, tensor isomorphism hardness in concise critical formats, and exact classical and entanglement-assisted zero-error capacity for finite-ring rank-threshold channels.
<!-- open-problem-archive-additions:end -->

<!-- recovered-research-proofs:start -->
- **[Recovered proofs from the research archive](RecoveredResearchProofs/RESULTS.md)** — Informal proofs resolving Kaspers–Pott’s design-isomorphism conjecture and refuting four of Fang’s collapse-pattern conjectures. Includes new equal-intersection design examples, the prime-square perfect-sequence classification, an exact six-job scheduling lower bound, and a base-two approximation for Euclidean TSP with unit-ball neighborhoods.
<!-- recovered-research-proofs:end -->

<!-- grochow-group-frontier:start -->
- **[Fitting-free epimorphisms, fixed nilpotent targets, and code-to-lattice equivalence](GrochowGroupFrontier/RESULTS.md)** — Informal proofs answering Grochow–Srivastava–Thakkar Open Question 3(1) for Cayley tables, extending Elder–Shen–Weiß Open Question 4.1 to a dichotomy for all fixed finite nilpotent targets in the finite-presentation and permutation-generator models, and reducing monomial code equivalence over every fixed extension field to lattice isomorphism. Also constructs minimum faithful actions for all class-two Cayley-table groups in polynomial time.
<!-- grochow-group-frontier:end -->

<!-- minimum-degree-crossovers:start -->
- **[Small permutation orbits, faithful degree, and dihedral quotients](MinimumDegreeCrossovers/RESULTS.md)** — Informal proof of NP-completeness for epimorphism from finite presentations onto D₈, answering Elder–Shen–Weiß Open Question 4.1. Companion results give the sharp factor-p approximation threshold at orbit cap p³, exponential inapproximability for central Heisenberg-power quotients, and NP-completeness of minimum faithful degree with just one p³-point orbit.
<!-- minimum-degree-crossovers:end -->

<!-- group-tensor-frontier:start -->
- **[Minimum permutation degree and tensor-isomorphism reductions](GroupTensorFrontier/RESULTS.md)** — Informal proof that Kantor–Luks §13, Problem 1 (Size of Representation Domain) is NP-complete, already for class-two odd-\(p\) groups given by bounded-orbit permutation generators with trivial quotient kernel. The group bridge proves TI-completeness on minimum-degree exponent-prime permutation presentations. Companion results give a linear-side determinant-profile kernel over fixed finite fields, exponential extension degrees for finite-field TI, and a deterministic signed local-algebra algorithm with unbounded residue degree.
<!-- group-tensor-frontier:end -->

<!-- cube-zero-determinant-absorption:start -->
- **[Absorbing odd automorphisms into one-sign tensor isomorphism](CubeZeroDeterminantAbsorption/RESULTS.md)** — Informal polynomial-time many-one reductions over F₃. An unrestricted one-sign comparison with an independent odd-automorphism test reduces to the asymmetric correction comparison. One-sign absorption holds when either conjunct belongs to the stated cube-zero multiplication families. The unrestricted reverse reduction remains open.
<!-- cube-zero-determinant-absorption:end -->

<!-- determinant-reverse-families:start -->
- **Determinant comparisons for orbit, component, and algebra families.** Single-instance reductions remove Cayley-table parity on colors with logarithmically many intrinsic 3-group orbits and graph parity with logarithmic marked classes inside components. Further reductions handle subspace arrangements generated by small intersections and odd automorphisms of square-zero-radical multiplication tensors. Informal proofs. [Results](DeterminantReverseFamilies/RESULTS.md)
<!-- determinant-reverse-families:end -->

<!-- graph-group-determinant-ti:start -->
- **Graph and group counterparts of the determinant TI chain.** Ordinary three-tensor isomorphism over F₃ is many-one equivalent to abstract isomorphism of class-two groups of exponent dividing nine given by permutation generators. The hardness construction uses orbits of size at most 81 and retains all three determinant signs on characteristic group sections. Further reductions compare marked graph, ternary-code, and Cayley-table isomorphism with the chain. Informal proofs. [Results](GraphGroupDeterminantTI/RESULTS.md)
<!-- graph-group-determinant-ti:end -->

<!-- marked-permutation-reverse:start -->
- **Marked permutation isomorphism equivalences.** Over F₃, marked monomial-label tensor isomorphism and marked subspace-arrangement isomorphism have the same many-one degree. Marked graphic-matroid isomorphism is many-one equivalent to marked graph isomorphism, including arbitrary graph 1- and 2-separations. The unsigned corollary answers the many-one question posed by Rao and Sarma. Informal proofs. [Results](MarkedPermutationReductions/RESULTS.md)
<!-- marked-permutation-reverse:end -->

<!-- tensor-determinant-intervals:start -->
- **Intermediate determinant comparisons for tensor isomorphism.** Over F₃, explicit many-one reductions refine the ordinary, one-sign, two-sign and special-linear chain. Includes 44 source-automorphism correction predicates and a seven-node upper chain whose reverse steps fail in the affine compiler model. Informal proofs. [Catalogue and reductions](TensorDeterminantIntervals/RESULTS.md)
<!-- tensor-determinant-intervals:end -->

<!-- tensor-determinant-families:start -->
- **Determinant restrictions for cyclic tensors and matrix multiplication factors.** Over F₃ the three signed problems on cyclically presented three-tensors have exactly the degree of unrestricted one-sign TI. Two even matrix multiplication factors give ordinary TI degree. SL-TI on symmetric or alternating matrix pencils has unrestricted two-sign degree under independent matrix maps. Additional reductions cover two algebraic families. Informal proofs. [Results and proofs](TensorDeterminantFamilies/RESULTS.md)
<!-- tensor-determinant-families:end -->

<!-- four-isomorphism-results:start -->
- **Four results on group, tensor, and matrix isomorphism** — [Informal proofs](FourIsomorphismResults/RESULTS.md). A succinct class-two group and prime-power tensor equivalence, NP-hardness of least extension degree for rational TI, a characteristic-two matrix-tuple isometry algorithm for specified residue factors, and a witness-preserving tensor kernel that removes repeated slice modules.
<!-- four-isomorphism-results:end -->

<!-- filtered-frobenius-orientation:start -->
- **Determinant cancellation in filtered Frobenius algebras** — [Informal proof](FilteredFrobeniusOrientation/FrobeniusOrientation.md). Gives deterministic polynomial-time reductions from first-mode determinant-one multiplication-tensor isomorphism to one ordinary TI instance for odd-dimensional algebras, symmetric Hilbert functions of odd socle degree, and compressed even-socle algebras satisfying an explicit parity condition. Works from raw tensor coordinates without a supplied grading or transporter. Includes exact finite controls and a [search/scope audit](FilteredFrobeniusOrientation/SearchAudit.md). **Does not close unrestricted TI versus SL-TI or claim publication priority; not Lean-formalized.**
<!-- filtered-frobenius-orientation:end -->

<!-- tensor-sign-packing:start -->
- [Packing Independent Determinant Tests in Tensor Isomorphism](TensorSignPacking/RESULTS.md) (informal proofs) — A single ordinary TI instance enforces binary linear equations whose variables are enabled by ordinary TI comparisons. This assembles determinants across arbitrary numbers of centroid blocks with local sign tests and gives one-instance packing of two independent signed comparisons on several identifiable families over $\mathbb F_3$. Unrestricted signed conjunction remains open.
<!-- tensor-sign-packing:end -->

<!-- tensor-determinant-conjunction:start -->
- [Ordinary Conjunctions in Determinant Tensor Isomorphism](TensorDeterminantConjunction/RESULTS.md) (informal proofs) — Over $\mathbb F_3$, all 30 catalogue comparisons retain their polynomial-time many-one degree after adjoining a list of ordinary tensor-isomorphism tests. Also gives a one-instance ordinary TI reduction for complete-intersection Frobenius inputs and a two-test upper bound for the cross-mode sign-correction problem.
<!-- tensor-determinant-conjunction:end -->

<!-- tensor-determinant-interval-collapses:start -->
- [Further Collapses in the Determinant Tensor Isomorphism Intervals](TensorDeterminantIntervalCollapses/RESULTS.md) — Informal many-one equivalences for the commutative multiplication and Frobenius candidates, with additional signed conjunction and upper interval reductions over F3. The unrestricted endpoint collapse remains open.
<!-- tensor-determinant-interval-collapses:end -->

<!-- tensor-determinant-interval-thirty:start -->
- [Thirty Candidate Degrees in the Determinant Tensor Isomorphism Intervals](TensorDeterminantIntervalThirty/RESULTS.md) — Informal deterministic many-one bounds for thirty new definitions over F3, ten in each closed interval. Includes determinant-plane balance and exact affine-probe counts. No strict Karp separation is claimed.
<!-- tensor-determinant-interval-thirty:end -->

<!-- tensor-determinant-lower-bounds:start -->
- [Lower Bounds for Removing Determinant Constraints in Tensor Isomorphism](TensorDeterminantLowerBounds/RESULTS.md) — Informal finite-field lower bounds for fixed tensor markers and low-degree equivariant encoders, plus optimal affine sign-query counts over F3. All three unrestricted many-one separations remain open.
<!-- tensor-determinant-lower-bounds:end -->

<!-- tensor-sign-projections:start -->
- [Determinant Sign Projections and Conjunctions in Tensor Isomorphism](TensorSignProjections/RESULTS.md) — Informal polynomial-time sign projections over F3, a single SL-TI instance for independent two-sign and one-sign comparisons, and three restricted reverse reductions. The unrestricted reverse reductions remain open.
<!-- tensor-sign-projections:end -->

<!-- tensor-sign-reduction-audit:start -->
- **[Two-sign to one-sign reduction audit](TensorSignReductionAudit/RESULTS.md)** — Informal research audit of pair-dependent multiplication networks, determinant representations, and finite orientation constructions over F_3. Documents unsuccessful routes and prior constructions recovered from the DAG; the unrestricted polynomial-time many-one reduction remains open. No new open-problem closure is claimed.
<!-- tensor-sign-reduction-audit:end -->

<!-- tensor-sign-conjunctions:start -->
- [Single-Instance Conjunctions for Determinant Signs](TensorSignConjunctions/RESULTS.md) — Informal one-instance reductions with logarithmic tested dimension or certified sign flexibility, an exact compiler for one signed and arbitrarily many ordinary TI conjuncts, and a common-encoding criterion for collapse to ordinary TI. The unrestricted two-sign to one-sign reduction remains open.
<!-- tensor-sign-conjunctions:end -->

<!-- tensor-isomorphism-collapses:start -->
- [Which TI Interval Problems Collapse?](TensorIsomorphismCollapses/RESULTS.md) — Informal many-one equivalences grouping 21 of the 22 TI interval entries into four ordered groups over F3, with the quadratic norm class between the endpoints. Includes an exact cubic norm transfer and the common Turing closure of twenty entries.
<!-- tensor-isomorphism-collapses:end -->

<!-- tensor-isomorphism-interval:start -->
- [Twenty Candidate Classes Between TI and SL-TI](TensorIsomorphismInterval/RESULTS.md) — Informal deterministic many-one interval proofs over \(\mathbb F_3\) for six determinant-subgroup problems, eight concise structural restrictions and six extension-field norm problems. Includes all sign-subgroup reductions and a three-character route to the endpoint comparison. Strictness is open.
<!-- tensor-isomorphism-interval:end -->

<!-- optimal-max-rank-and-descent:start -->
- [Optimal Max-Rank Hardness and Extension Spectra for Tensor Isomorphism](OptimalMaxRankAndDescent/RESULTS.md) — Informal proofs of TI-completeness for recognizable, balanced, absolutely indecomposable tensors at optimal all-mode maximum matrix rank, and of a complete classification of extension-degree spectra with a nilpotent descent theorem.
<!-- optimal-max-rank-and-descent:end -->

<!-- isomorphism-extension-and-rank:start -->
- [Four Results on Tensor, Graph, and Algebra Isomorphism](IsomorphismExtensionAndRank/RESULTS.md) — Informal proofs of minimum-extension-degree NP-completeness on a raw recognizable tensor family, TI-completeness for low-slice-rank scalar-adjoint tensors, local-generator canonization, and graph reconstruction from absolutely irreducible determinant forms.
<!-- isomorphism-extension-and-rank:end -->

<!-- special-linear-tensor-frontier:start -->
- [Four Further Approaches to Special-Linear Tensor Isomorphism](SpecialLinearTensorFrontier/RESULTS.md) — Informal progress on Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9, covering raw scalar-stabilizer pairs with split determinant pencils, coupled four-layer words in matrix algebras, exact projective products by point counting, and determinant pins on singular Frobenius-form pencils.
<!-- special-linear-tensor-frontier:end -->

<!-- determinant-tensor-routes:start -->
- [Four Routes to Determinant-Constrained Tensor Isomorphism](DeterminantTensorRoutes/RESULTS.md) — Informal progress on Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9, including overlapping contraction flags, full determinant cosets at logarithmic smallest-mode rank, Pfaffian pins in fixed characteristic, and determinant tests for associative action tensors.
<!-- determinant-tensor-routes:end -->

<!-- isomorphism-invariant-zoo:start -->
- [Isomorphism Invariant Zoo](IsomorphismInvariantZoo/RESULTS.md) — Twenty informal constructions for tensor, group, code, gain-graph and cubic-form equivalence, extending the early Rune, Ley, Sigil, Ward and Trellis ideas. Includes exact determinant corrections within congruence classes, canonical tensor flags, a code-to-GI reduction parameterized by the number of bases, and NP-completeness of epimorphism for a compact metabelian permutation-group family.
<!-- isomorphism-invariant-zoo:end -->

<!-- further-invariant-transfers:start -->
- [Four Invariant Transfers in Isomorphism](FurtherInvariantTransfers/RESULTS.md) — Informal proofs giving a negative answer to Agrawal–Saxena’s real-and-congruence cubic equivalence question, uniform NC algorithms for subgroup descent in arbitrary permutation-group quotients, an exact shared-phase switching algorithm for bounded-degree gain graphs, and a determinant-constrained monomial tensor reduction over finite chain rings.
<!-- further-invariant-transfers:end -->

<!-- invariant-transfers-to-isomorphism:start -->
- **[Smooth Cubics, Parallel Group Cores, and Exact Phase Transport](InvariantTransfersToIsomorphism/RESULTS.md)** — Four informal results on GI-hardness of smooth cubic hypersurface isomorphism, deterministic uniform NC for subgroup cores of permutation-group quotients, determinant-one monomial tensor transport over varying finite fields, and exact Butson and cyclic gain equivalence.
<!-- invariant-transfers-to-isomorphism:end -->

<!-- early-invariant-isomorphism:start -->
- **[Exact Isomorphism Reductions from Early Invariants](EarlyInvariantIsomorphism/RESULTS.md)** — Informal proofs of GI-completeness for collinearity isomorphism on a fixed smooth cubic, and a factorization-free reduction from cyclic phase equivalence with binary moduli to graph isomorphism. The phase construction also applies to full-support tensors under monomial actions in every mode.
<!-- early-invariant-isomorphism:end -->

<!-- isomorphism-frontiers:start -->
- [**Parallel Lower Central Series and Average-Case Matrix-Code Conjugacy**](IsomorphismFrontiers/RESULTS.md) — Informal proofs answering Babai–Luks–Seress §10 Problem 3 and Li–Li–Qiao–Tao–Wang Problem 1.6 (version 2). Includes succinct tensor encodings of field-extension power equations and a finite-unitary orbit classification.
<!-- isomorphism-frontiers:end -->

<!-- quotient-groups-and-canonical-tensors:start -->
- **[Quotient Groups, Code Equivalence, and Canonical Tensor Trains](QuotientGroupsAndCanonicalTensors/RESULTS.md)** — Informal proofs answering Levet–Srivastava–Thakkar's normal-centralizer and unrestricted quotient-socle questions, Schrock's sloped genus-two quotient question, and both of Vilmart's canonical LDPU complexity questions. Also gives deterministic hidden extension-linear matrix-code equivalence over finite and number fields and a counterexample and repair for Couvreur–Debris-Alazard–Gaborit Proposition 32. Publication priority remains unverified.
<!-- quotient-groups-and-canonical-tensors:end -->

<!-- parallel-group-algorithms-and-isomorphism:start -->
- **[Parallel Group Algorithms and Isomorphism Proofs](ParallelGroupAlgorithmsAndIsomorphism/RESULTS.md)** — Informal proofs answering Levet–Srivastava–Thakkar Problems 12.1, 12.4 and 12.5 and Levet's Shonan permutation-socle question, together with Schrock's flat-pencil conjectures and Horlemann et al.'s linear monomial-model question. Also records Qiao's fixed-format tensor-isomorphism bound as a consequence of Kayal's theorem, and a sampler for Narayanan's finite-field definition of nondegeneracy. Publication priority remains unverified.
<!-- parallel-group-algorithms-and-isomorphism:end -->

<!-- four-code-and-group-iso-results:start -->
- **[Four Results on Code and Group Isomorphism](FourCodeAndGroupIsoResults/RESULTS.md)** — Informal answers to the nonprime-field code-to-lattice reduction and monomial companion questions in Horlemann et al., the sharp random-code rigidity transition left by Li–Wang–Zhou, and Schrock's flat genus-two conjectures 4.4.4.1 and 4.4.4.3. The lattice reduction is polynomial in block length and field order. Publication priority is pending.
<!-- four-code-and-group-iso-results:end -->

<!-- four-algebraic-isomorphism-transfers:start -->
- **[Four Transfers in Finite-Dimensional Algebra and Isomorphism](FourAlgebraicIsomorphismTransfers/RESULTS.md)** — Informal proofs of polynomial-time characteristic-two tuple isometry with commutative adjoint residue, a group epimorphism and subcode-equivalence bridge with improved Cayley-table bounds for Question 3(5), TI-completeness of a stable-equivalence family, and an exact positive-characteristic closed-orbit encoding of finite-field TI.
<!-- four-algebraic-isomorphism-transfers:end -->

<!-- ternary-determinant-parity:start -->
- **[Determinant-Sign Tests for Ternary Tensor Transporters](TernaryDeterminantParity/RESULTS.md)** — Informal progress on Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9. Gives one ordinary ternary TI instance for specified nonsplit determinant frames and their split local-ring lifts, and one ordinary binary TI instance for ternary tensors with logarithmic-dimensional permutable blocks. The unrestricted same-field question remains open.
<!-- ternary-determinant-parity:end -->

<!-- local-determinant-transfers:start -->
- **[Determinant Constraints in Local-Ring Tensor Isomorphism](LocalDeterminantTransfers/RESULTS.md)** — Gives a polynomial-time reduction from special-linear tensor isomorphism over split binary square-zero algebras and a multigraded binary family to ordinary binary TI. Over other coefficient fields the derivation construction enforces a principal-unit determinant constraint. Also audits the Qiao–Zhang interfaces and gives a direct determinant-constrained local lifting proof with conditional residue-field exponential time. The unrestricted finite-field question remains open. Informal proofs.
<!-- local-determinant-transfers:end -->

<!-- november-group-iso-transfers:start -->
- **[Four Transfers from Polynomial-Time Group Isomorphism](NovemberGroupIsoTransfers/RESULTS.md)** — Uses the Qiao–Zhang manuscript and its finite-rings follow-up to obtain complete three-tensor isomorphism cosets with a residue-field exponential bound independent of nilpotent length, singly exponential sum-rank code equivalence, polynomial table-time nonassociative ring isomorphism, and marked group epimorphism search and counting with bounded-rank radical layers. The epimorphism result addresses parts of Grochow–Srivastava–Thakkar Open Question 3. Informal proofs, with dependencies stated.
<!-- november-group-iso-transfers:end -->

<!-- four-ti-almost-all:start -->
- **[Almost-All Ordinary Four-Tensor Isomorphism](FourTIAlmostAll/RESULTS.md)** — Strengthens Li–Li–Qiao–Tao–Wang Problem 1.7 to $1-o(1)$ coverage over every fixed finite field. A deterministic polynomial-bit-time algorithm recognizes a uniformly random first tensor with high probability, decides against every second tensor, and recovers transporters. The proof uses inverse flattenings, crossed contractions and a fixed-field Fourier estimate. Includes inverse-polynomial failure bounds of any fixed order and lifting to Galois rings. Informal proof.
<!-- four-ti-almost-all:end -->

<!-- effective-local-quiver-comparisons:start -->
- [Four effective local-quiver comparisons](LocalQuiverIsomorphism/RESULTS.md) — Informal proofs of GI-complete raw tensor deformation classes, exact all-orders normalization for fixed-arrow quiver lifts and deterministic transporter counts, linear-size TI equivalence for genuinely obstructed algebra lifts, and polynomial moving-slice transporter search and determinant counts over truncated local rings under a geometric frame promise.
<!-- effective-local-quiver-comparisons:end -->

<!-- intrinsic-isomorphism-crossovers:start -->
- [Intrinsic structures in tensor and algebra isomorphism](IntrinsicIsomorphismCrossovers/RESULTS.md) — Informal proofs of a linear-dimension tensor reduction to global-dimension-two derived equivalence, graph-isomorphism hardness with identical Hochschild cup algebras, deterministic recovery from the Hochschild Lie bracket and a recognizable graph-isomorphism-complete tensor family, linear-length fixed-residue tensor reductions, and degree-preserving proof translations among the five tensor actions.
<!-- intrinsic-isomorphism-crossovers:end -->

<!-- isomorphism-cohomology-crossovers:start -->
- [Tensor, group and algebra isomorphism crossovers](IsomorphismCohomologyCrossovers/RESULTS.md) — Informal proofs of tensor-isomorphism hardness of derived equivalence at global dimension two, linear-length reductions among the five free-module tensor actions over commutative rings, constant-degree comparisons for two graph-to-tensor routes and characteristic-two matrix-congruence degree bounds (Galesi–Grochow–Pitassi–She Open Questions 7.5 and 7.3), and polynomial exact epimorphism counting for homocyclic Sylow complements (restricted Grochow–Srivastava–Thakkar Open Questions 2 and 3(4)).
<!-- isomorphism-cohomology-crossovers:end -->

<!-- group-tensor-crossovers:start -->
[Four crossovers in group and tensor isomorphism](GroupTensorCrossovers/RESULTS.md) — AI-assisted informal proofs of FOLL chief and composition series for arbitrary Cayley-table groups, an NC solution to Levet’s Question 8.2 under the stated index promise, tensor-isomorphism hardness of derived equivalence in global dimension at most three, and Las Vegas polynomial-time characteristic-two matrix tuple isometry for square-zero adjoint radical.
<!-- group-tensor-crossovers:end -->

<!-- logspace-minimum-generation-recurrent-cayley:start -->
[Logspace greedy generator replay on Cayley tables in Lean](LogspaceMinimumGenerationRecurrentCayley/README.md) — Verified components for Collins–Grochow–Levet–Weiß Question 8.1. A finite machine finds the first greedy generator from a raw Cayley table in logarithmic workspace, and a finite replay machine recovers any requested greedy entry from a stored ordinal and initialized workspace. The two use the same native connectivity machine and workspace constant. The unrestricted minimum-generator search theorem remains informal.
<!-- logspace-minimum-generation-recurrent-cayley:end -->

<!-- logspace-minimum-generation-cayley-replay:start -->
[Physical Cayley query and generator replay in Lean](LogspaceMinimumGenerationCayleyReplay/README.md) — Verified components for Collins–Grochow–Levet–Weiß Question 8.1, including physical endpoint decoding, ordinal generator replay, and a silent verdict adapter for nested queries. The complete connectivity and unrestricted search machines remain to be formalized.
<!-- logspace-minimum-generation-cayley-replay:end -->

<!-- logspace-minimum-generation-physical-callbacks:start -->
[Physical Cayley and Berkowitz callbacks in Lean](LogspaceMinimumGenerationPhysicalCallbacks/README.md) — Verified components for Collins–Grochow–Levet–Weiß Question 8.1, including a finite-machine compiler, raw Cayley trial setup, a weighted Gram controller, and streamed arithmetic with exact suspension bounds. The unrestricted search theorem remains informal.
<!-- logspace-minimum-generation-physical-callbacks:end -->

<!-- logspace-minimum-generation-lean-steps-1-to-4:start -->
[Cayley-table input and quotient access in Lean](LogspaceMinimumGenerationLeanSteps1To4/README.md) — Verified components for Question 8.1 covering raw table decoding, connectivity-to-word search, subgroup and chief queries, and the residual replay interface. The unrestricted search theorem remains informal.
<!-- logspace-minimum-generation-lean-steps-1-to-4:end -->

<!-- logspace-minimum-generation-lean:start -->
[Lean components for logspace minimum generation](LogspaceMinimumGenerationLean/README.md) — Verified Cayley-table, Frattini and Gaschütz lifting, quotient replay, and semisimple generation lemmas for Collins–Grochow–Levet–Weiß Question 8.1. The complete search proof is informal. The existence of the unrestricted logspace machine remains to be formalized.
<!-- logspace-minimum-generation-lean:end -->

<!-- logspace-minimum-generation:start -->
[Minimum generating sets in deterministic logspace](LogspaceMinimumGeneration/Proof.md) — Informal proof answering Collins–Grochow–Levet–Weiß Question 8.1. Given the Cayley table of an arbitrary finite group, the algorithm outputs an actual minimum generating set in logarithmic workspace. It queries the alternating solvable-radical and semisimple-socle quotients directly from the input and uses separate lifting algorithms for the two kinds of layers. Includes the [generator-number proof and supporting results](LogspaceMinimumGeneration/README.md). Publication priority is unestablished.
<!-- logspace-minimum-generation:end -->

<!-- generation-and-algebraic-equivalence:start -->
[Exact Generation, Principal Minors, and Algebraic Equivalence](GenerationAndAlgebraicEquivalence/README.md) — Informal proofs.

- [Exact magma generation](GenerationAndAlgebraicEquivalence/ExactMagmaGeneration.md) is DP-complete. Answers Collins–Grochow–Levet–Weiß, §7.3.
- [Regular transformation semigroup rank](GenerationAndAlgebraicEquivalence/RegularTransformationSemigroups.md) satisfies the Stirling-number bound of Gray's Open Problem 2.
- [Characteristic-two symmetrization](GenerationAndAlgebraicEquivalence/CharacteristicTwoSymmetrization.md) has a constructive deterministic polynomial-time algorithm. This covers the symmetrization task of Ivanyos–Qiao's first open problem.
- [Extension-field code equivalence to lattices](GenerationAndAlgebraicEquivalence/CodeEquivalenceToLattice.md) gives bit-polynomial reductions for the permutation and signed-permutation variants.
- [Principal-minor oracle reconstruction](GenerationAndAlgebraicEquivalence/PrincipalMinorOracle.md) requires exponentially many individual-minor queries, answering the oracle question of Aravind et al.
<!-- generation-and-algebraic-equivalence:end -->

<!-- four-tensor-and-group-isomorphism-results:start -->
[Four Tensor and Group Isomorphism Results](FourTensorAndGroupIsomorphismResults/README.md) — Four informal proofs.

- [Class-two groups with bounded derived exponent](FourTensorAndGroupIsomorphismResults/group.md). Gives $N^{\widetilde O(\sqrt{\log_p N})}$ isomorphism time for odd $p$ with bounded commutator exponent and for $2$-groups with elementary abelian derived subgroup. The groups themselves may have unbounded exponent.
- [Determinant-resolved tensor isomorphism](FourTensorAndGroupIsomorphismResults/sl.md). Searches and counts transporters by determinant triple over fixed finite commutative rings with a subquadratic exponent in the side length.
- [Balanced order reduction](FourTensorAndGroupIsomorphismResults/order.md). Changes order-$d$ free tensors to three-tensors with side length $O(d^6 n^{\lceil d/3\rceil})$ over any commutative ring.
- [Nonfree tensor isomorphism](FourTensorAndGroupIsomorphismResults/torsion.md). Gives subquadratic-exponent time for tensors in arbitrary explicitly presented modules over fixed finite principal ideal rings, using the original generator counts.

Internal mathematical audits and attribution included. Publication priority unestablished.
<!-- four-tensor-and-group-isomorphism-results:end -->

<!-- subquadratic-exponent-ring-tensor-isomorphism:start -->
[Subquadratic-Exponent Tensor Isomorphism over Fixed Integer Moduli](SubquadraticExponentRingTensorIsomorphism/PROOF.md) — Gives an exact $2^{O(n^{7/4}\log(n+2))}$-time algorithm for unrestricted free three-tensor isomorphism over every fixed even integer modulus, including $\mathbb Z/4\mathbb Z$, and a $2^{O(n^{3/2}\log^2(n+2))}$ bound for fixed odd moduli. Combines linear-size alternating markers, short probe lists and ordered tuple isometry. Includes a separate [class-2 group encoding](SubquadraticExponentRingTensorIsomorphism/GROUP.md) and exact finite checks for that encoding. Informal proof with independent mathematical audits. Publication priority unestablished.
<!-- subquadratic-exponent-ring-tensor-isomorphism:end -->

<!-- prime-power-tensor-isomorphism:start -->
[Prime-Power Tensor Isomorphism](PrimePowerTensorIsomorphism/PROOF.md) — Reduces unrestricted tensor isomorphism over $\mathbb Z/4\mathbb Z$ to ordinary binary tensor isomorphism by retaining the carry in a quadratic augmentation quotient. Proves deterministic polynomial-time many-one equivalence of the free and arbitrary-module versions over fixed finite commutative rings with the same prime divisors of their characteristics. The [audit](PrimePowerTensorIsomorphism/AUDIT.md) credits the established carry machinery and explains the connection to the same-characteristic finite-field clause of Grochow–Qiao’s Open Question 7.6. Informal proof. Publication priority unestablished.
<!-- prime-power-tensor-isomorphism:end -->

<!-- crossed-flattening-benchmark:start -->
[Crossed-flattening tensor-isomorphism benchmark](CrossedFlatteningBenchmark/BENCHMARK.md) — Benchmark of constructive exact tensor matching on published MatTen, Semeion and orthogonal-array inputs. Reports complete coverage censuses, exact witness checks, cold and resident runtime measurements against CaDiCaL and Z3 adapters, and the effect of fraction-free rational arithmetic.
<!-- crossed-flattening-benchmark:end -->

<!-- tensor-coordinate-recovery:start -->
[Recovering hidden coordinates directly from tensors](TensorCoordinateRecovery/RESULTS.md) — AI-assisted informal proofs. Gives constructive ordinary and determinant-one isomorphism on a generic crossed-flattening class, maximal pairwise repetition extraction and recovery of labeled slice subspaces, stable block recovery in noisy data, and growing-width determinant-labeled pencil algorithms.
<!-- tensor-coordinate-recovery:end -->

<!-- four-isomorphism-research-bets:start -->
[Four algorithmic results on pencils, groups, channels, and designs](FourIsomorphismResearchBets/RESULTS.md) — AI-assisted informal proofs. Constructs rational binary-pencil transporters and isolates the determinant-one norm conditions, recovers rank-metric quotient information with group Weisfeiler–Leman refinement, derives quantitative separation and graph recovery for noisy isospectral Choi matrices, and reconstructs vectorial bent functions from unlabeled vanishing-flat designs.
<!-- four-isomorphism-research-bets:end -->

<!-- tensor-isomorphism-advances:start -->
[Four advances in tensor, group, and geometric isomorphism](TensorIsomorphismAdvances/RESULTS.md) — AI-assisted informal proofs. Gives unrestricted tensor-isomorphism encodings by pure quadratic Hamiltonian shears and smooth rational Fano varieties of Picard rank two, a compact class-two group family with fixed commuting relations, character-degree multiplicities and bounded-generator probe counts, and an exact number-field norm obstruction in regular semisimple determinant-one binary pencils.
<!-- tensor-isomorphism-advances:end -->

<!-- further-isomorphism-transfers:start -->
[Four further isomorphism transfers](FurtherIsomorphismTransfers/RESULTS.md) — AI-assisted informal proofs. Gives an exact reduction of arbitrary ordered 3-tensor isomorphism to polynomial conjugacy of quadratic symplectic maps over any field, a deterministic polynomial-time rational TI and SL-TI algorithm for square three-slice pencils with geometrically irreducible determinant, and graph-isomorphism equivalences for isospectral entanglement-breaking channels and specified persistence local systems.
<!-- further-isomorphism-transfers:end -->

<!-- tensor-isomorphism-structural-combinations:start -->
[Four structural combinations for tensor isomorphism](TensorIsomorphismStructuralCombinations/COMBINATIONS.md) — AI-assisted informal proofs. Reduces arbitrary ordered 3-tensor isomorphism over any field to abstract isomorphism of smooth rational projective varieties with a fixed Tate motive per format. Realizes prescribed Frobenius isomorphism profiles and every finite abelian everywhere-local genus. Gives graph-isomorphism equivalences for recognizable wide Peirce and recoverable rank-one tensor classes, with separate determinant-one results.
<!-- tensor-isomorphism-structural-combinations:end -->

<!-- torsor-proof-circuit-crossovers:start -->
[Torsors, proof complexity, and group circuits](IsomorphismAndProofComplexityCrossovers/AUDIT.md) — AI-assisted informal proofs. Realizes torsors of linear algebraic groups as ordinary three-tensor transporters up to explicit split rational factors. Gives an explicit rational pair of side length 328 with geometrically connected stabilizers that is isomorphic over every completion and inequivalent over the rationals. Proves exact exponential Geometric IPS degree on an explicit Boolean polynomial system despite a linear-size ordinary certificate, a sparse simulation for low-pointwise-rank inversion over finite fields, and a quantitative depth bound for arbitrary Cayley-table subgroup membership. Includes the [supporting inversion proofs](InversionProofComplexity/AUDIT.md).
<!-- torsor-proof-circuit-crossovers:end -->

<!-- inversion-proof-complexity:start -->
[Inversion in algebraic proofs of tensor nonisomorphism](InversionProofComplexity/AUDIT.md) — AI-assisted informal proofs. On explicit concise semisimple multiplication tensors in every fixed positive characteristic, ordinary Polynomial Calculus needs exponential sparse size while fully annotated degree-five PC+INV refutations have polynomial size and use one inversion with variable-or-zero entries. Gives a sharp symbolic-rank and degree bound on eliminating inversion steps, exact proof-degree transfer under regular-sequence pullbacks, and an exponential ordinary-PC versus polynomial annotated PC+INV separation for succinct special-group isomorphism equations. Also gives a polynomial-size Geometric IPS construction from one-linear-form certificates with finite-field axioms. Includes scope, attribution, and exact controls.
<!-- inversion-proof-complexity:end -->

<!-- matrix-code-equivalence-benchmark:start -->
[Matrix-Code Equivalence benchmark](MatrixCodeEquivalenceBenchmark/README.md) — Executable prime-field solver and packed binary backend extending the tensor rank-profile method to left–right equivalence of matrix codes. It decided all 89 independently labelled pairs of published Morrison representatives and recovered a witness for the 4 × 6 Oxford MEDS teaching example. It beat an exact two-row reference on four of six matched Morrison pairs, and on a synthetic rectangular binary cohort the richer rank profiles improved end-to-end time by 18.5× against the same solver with single-word ranks. Includes informal proofs, exact controls, runnable code and raw timings.
<!-- matrix-code-equivalence-benchmark:end -->

<!-- balanced-ti-benchmarks:start -->
[Balanced Tensor Isomorphism benchmark](BalancedTensorBenchmark/README.md) — Executable binary tensor-isomorphism pipeline using the balanced product trees. Includes an implicit encoder, smaller exact rank and spectral tags, exact native backends, and reproducible Traces and CaDiCaL comparisons. The implicit pipeline decided 106 of 106 inputs. With the same grouped-rank backend and a 250 ms native budget, balanced groups completed 105 of 106 and the half split completed 74. With a common fallback, the balanced layout reduced median order-12 runtime from 11.77 ms to 9.61 ms. The executable and smaller tag proofs were reviewed informally, with exact controls. The original reduction has its separate Lean certificate.
<!-- balanced-ti-benchmarks:end -->

<!-- isomorphism-crossovers-round-three:start -->
[Cayley group membership and tensor isomorphism crossovers](IsomorphismCrossoversRoundThree/AUDIT.md) — AI-assisted informal proofs. Gives polynomial-size uniform circuits of depth o(log n) for subgroup membership in arbitrary Cayley tables and depth O(log log n) when the generated subgroup has bounded-rank nonabelian composition factors, addressing part of Stober–Thumm–Weiß Question 39(2). Reduces finite-field tensor isomorphism to literal scalar extensions in the same fixed characteristic at unchanged tensor dimensions. Establishes constant-degree Polynomial Calculus equivalence for graph isomorphism and Grigoriev bare multiplication tensors, a variant of Galesi–Grochow–Pitassi–She Question 7.5. Gives a fixed-signature algebraic reduction for special-linear orbit closure intersection of all matrix pencils, the one-mode-dimension-two case of Lysikov–Walter Question I.13, using Pervouchine’s invariant classification. Publication priority is unestablished.
<!-- isomorphism-crossovers-round-three:end -->

<!-- isomorphism-crossovers-round-two:start -->
[Finite-ring tensor isomorphism, quartic degeneration, and group algorithms](IsomorphismCrossoversRoundTwo/AUDIT.md) — AI-assisted informal proofs. Reduces module and free tensor isomorphism over each fixed finite commutative ring of characteristic p^e to ordinary tensor isomorphism over the prime field, with reverse reductions. Compiles the full degeneration order of an ordinary tensor into one symmetric balanced quartic and proves NP-hardness of directed containment even when all polynomial invariants agree. Gives logspace-uniform FOLL cyclic basis extraction and canonical labeling for abelian Cayley tables and AC⁰ decision at fixed exponent. Gives deterministic logspace and uniform FOLL algorithms outputting minimum generating sets for nilpotent groups, answering Collins–Grochow–Levet–Weiß Remark 7.7. Answers Collins–Levet Question 8.2 by recognizing simplicity in uniform FOLL and computes minimal normal subgroups and nonabelian socle factors in that depth. Extends the central-extension algorithm beyond product quotients under an explicit prime-detection condition, including the coprime case of Grochow–Qiao Open Problem 8.3. Includes supporting proofs and exact finite checks. Publication priority is unestablished.
<!-- isomorphism-crossovers-round-two:end -->

<!-- four-isomorphism-proof-crossovers:start -->
[Four crossovers in isomorphism and proof complexity](IsomorphismProofCrossovers/AUDIT.md) — AI-assisted informal proofs. Shows every inconsistent polynomial system refutes at its maximum axiom degree in the published PC+INV proof-line degree model, giving degree-three geometric tensor nonisomorphism refutations and refuting Galesi–Grochow–Pitassi–She Conjecture 1.7. With charged circuit annotations, PC+INV and the Ideal Proof System have polynomial-size translations in both directions. Extends both perfect product quotient cases of Grochow–Qiao Theorem 7.1 to arbitrary abelian centers in polynomial Cayley-table time. Gives a balanced orthogonal and unitary d-to-3 tensor reduction of total side dimension O(n^ceil(d/3)), and explicit sparse closed symmetric quartic orbits requiring invariant degree Θ(n·2^n) to separate. Includes exact finite controls. Novelty remains subject to review.
<!-- four-isomorphism-proof-crossovers:end -->

<!-- central-extension-cosets:start -->
[Group isomorphism through central extension cosets](CentralExtensionCosets/PROOF.md) — AI-assisted informal proof, not Lean-verified; publication priority unestablished. Combines finite-ring unit orbits, prime-power subgroup transport, and extension cohomology to process solvable cosets of quotient maps in polynomial Cayley-table time for central kernels. For raw class-two groups, gives polynomial time times complete-flag counts for the equal-order cyclic blocks of the central quotient; in particular, polynomial time when those multiplicities are bounded, without a bound on total rank or exponents. Includes witnesses, full isomorphism cosets and exact counts. Does not claim an unrestricted record or closure of the general abelian-radical or TI versus SL-TI questions.
<!-- central-extension-cosets:end -->

<!-- abelian-extension-linearization:start -->
[Polynomial isomorphism of diagrams of abelian group extensions](AbelianExtensionLinearization/PROOF.md) — AI-assisted informal proof. Reduces simultaneous isomorphism of abelian extensions, with supplied quotient isomorphisms, commuting arrows, and marked elements, to one finite-module isomorphism instance. Decision and search are polynomial in the bit length of explicit quotient/action/cocycle data, with binary-encoded kernels. Cayley-table inputs also admit full cosets and exact counts without computing ring unit groups. Answers Skresanov’s quotient-generator question and the Theorem 6.11 extension requested in the first part of Grochow–Qiao Open Problem 8.1; does not settle its unrestricted polynomial-time question.
<!-- abelian-extension-linearization:end -->

<!-- group-graph-tensor-crossovers:start -->
[Group, graph, and tensor isomorphism crossovers](GroupGraphTensorCrossovers/PROOF.md) — AI-assisted informal proofs. Answers Skresanov's generator-bound question for lifting over arbitrary abelian kernels and the abelian-radical extension part of Grochow–Qiao Open Problem 8.1. Gives NP-completeness of succinct Fitting-free Group Epimorphism even on a family with polynomial-time isomorphism, exact epimorphism counting for coprime elementary-abelian layers from Cayley tables, and polynomial Frattini-coset lifting under bounded composition factors. The graph-tensor constructions preserve exact transporters and permutation parity, allow raw tensor decoding, and transfer a linear refutation-degree lower bound to sparse cubic-form equivalence.
<!-- group-graph-tensor-crossovers:end -->

<!-- group-isomorphism-and-epimorphisms:start -->
[Group isomorphism search, counting, and epimorphisms](GroupIsomorphismAndEpimorphisms/PROOF.md) — AI-assisted informal proofs. Search, exact counting, and automorphism generators reduce in polynomial time to isomorphism decision for every finite $p$-group, using only same-prime $p$-group queries. A separate reduction keeps Frattini-class-two queries inside that class. Answers Grochow–Srivastava–Thakkar Open Question 3(1), the constant-size clause of 3(2), and the cited odd generalized-Heisenberg quotient case of 3(3) with constructive algorithms and exact epimorphism counts.
<!-- group-isomorphism-and-epimorphisms:end -->

<!-- simple-quasigroups-and-circuit-bounds:start -->
[Simple quasigroup generators, Cayley circuit bounds, and graph multiplicities](SimpleQuasigroupsAndCircuitBounds/PROOF.md) — AI-assisted informal proofs. Answers Grochow–Kardeş–Levet's finite-simple-quasigroup generation question by constructing simple loops of order $8^m$ requiring exactly $2m$ generators. Extends Cayley-table lower bounds to depth-three circuits with bounded output fan-in. Gives a sublinear graph-size exponent for the multiplicity-obstruction part of Grochow–Urisman Question 1.10, with a separate degree-dependent factor, and proves the Carlson–Kovács factorization assertion for every finite $p$-group with central Frattini subgroup.
<!-- simple-quasigroups-and-circuit-bounds:end -->

<!-- cayley-circuits-and-decompositions:start -->
[Cayley-table lower bounds, quasigroup decomposition, and characteristic-two symmetrization](CayleyCircuitsAndDecompositions/PROOF.md) — AI-assisted informal proofs. Answers Grochow–Kardeş–Levet Question 7.1 and strengthens the bound for Question 7.3 with $2^{\Omega(\sqrt n)}$ lower bounds for both CNFs and DNFs on valid Abelian Cayley tables along an infinite sequence of orders $n=3^r$. Answers Johnson–Levet–Vojtěchovský–Widholm Question 7.4 with a deterministic polynomial-time algorithm for fully refined direct product decomposition of arbitrary quasigroups. Answers the symmetrization part of Ivanyos–Qiao's characteristic-two question constructively over every characteristic-two field. Also refutes Osterlund's Loewy-length conjecture for regular-module tensor products and resolves the Frattini-class-two case of Carlson–Kovács over arbitrary coefficient fields of characteristic $p$.
<!-- cayley-circuits-and-decompositions:end -->

<!-- cayley-table-and-group-algebra:start -->
[Cayley-table and modular group algebra results](CayleyTableAndGroupAlgebra/PROOF.md) — AI-assisted informal proofs answering Johnson, Levet, Vojtěchovský and Widholm’s Questions 7.1–7.3 and 7.5. They prove bounded count-free Weisfeiler–Leman dimension for uniquely decomposable groups, constant-round counting Weisfeiler–Leman without uniqueness, and deterministic logspace algorithms for fully refined group decomposition and central quasigroup isomorphism. The two Weisfeiler–Leman results apply to groups with boundedly generated indecomposable factors. They answer García-Lucas, del Río and Sakurai’s Remark 7 over all characteristic-p fields. The collection also gives sharp Cayley-table recovery bounds, including a negative answer to Huh’s Open Problem 2 under scalar tensor-entry sampling. The modular group algebra proof recovers Sakurai’s earlier answer to Question D.
<!-- cayley-table-and-group-algebra:end -->

<!-- hypoworlds-case-proofs:start -->
[HypoworldsCaseProofs/PROOF.md](HypoworldsCaseProofs/PROOF.md) — Five AI-assisted informal results using exhaustive case crossing. Gives a quasipolynomial versus $2^{\Theta((\log n)^3)}$ depth-three/DNF separation on the same canonical Group Isomorphism promise, sharp symmetric-group occurrence recovery in even degree, and $\Theta_2^{\mathrm P}$-completeness for both monophonic position colouring variants at diameter two. Also constructs an absolutely simple evolution-algebra Hasse counterexample over $\mathbb Q(\sqrt{-3})$ and classifies the maximal automorphism orders and equality types of simple evolution algebras over every field.
<!-- hypoworlds-case-proofs:end -->

<!-- isomorphism-and-graph-complexity:start -->
[IsomorphismAndGraphComplexity/PROOF.md](IsomorphismAndGraphComplexity/PROOF.md) — Abelian group isomorphism, symmetric-group occurrences, and two complexity classifications. Answers Grochow–Kardeş–Levet Question 7.3 with a quasipolynomial DNF lower bound on valid Abelian Cayley tables, and resolves the converse after Grochow–Urisman Lemma 6.11(2) with a counterexample and an exact sufficient padding bound. Reduces linear code equivalence to lattice isomorphism over every fixed non-prime finite field and proves $\Theta_2^{\mathrm P}$-completeness of Monophonic Position Set at diameter two. An additional note addresses the algorithmic clauses of Kaygorodov–Martín González–Viruel Question 50. AI-assisted informal proofs.
<!-- isomorphism-and-graph-complexity:end -->

<!-- audited-informal-open-problems:start -->
[AmannNilpotentRigidity/Proof.md](AmannNilpotentRigidity/Proof.md) — Amann, Theorem 2.2 conjecture. A uniform cohomology-ring obstruction gives quasi-isometric rigidity for the stated family for every k ≥ 2. Informal proof. [Original paper](https://arxiv.org/abs/1710.04542)

[NormalizedQuarticTensorCones/ExactMembership.md](NormalizedQuarticTensorCones/ExactMembership.md) — Ke–Honorio cone-membership question. Exact membership in the paired-entry normalized Carathéodory symmetric tensor cone is NP-complete at order four, even with balance. Informal proof. [Original paper](https://jmlr.org/papers/volume23/22-0232/22-0232.pdf)

[NormalizedQuarticTensorCones/Positivity.md](NormalizedQuarticTensorCones/Positivity.md) — Ke–Honorio, Appendix C. Positive semidefiniteness testing is coNP-hard for quartic tensors with the prescribed paired-index entries fixed to one. Informal proof. [Original paper](https://jmlr.org/papers/volume23/22-0232/22-0232.pdf)

[ExceptionalCopositivePlus/Proof.md](ExceptionalCopositivePlus/Proof.md) — Bomze–Dür exceptional copositive-plus question. Gives an exceptional boundary example and a separate 3 × 3 counterexample to Theorem 4.8 and Corollary 4.14 as printed. Informal proof. [Original paper](https://doi.org/10.1007/s10013-024-00722-x)

[PositivePolynomialBorderRank/Proof.md](PositivePolynomialBorderRank/Proof.md) — Klingler–Netzer–De las Cuevas, Outlook question. Positive polynomial decompositions can have an unbounded gap between SOS rank and border SOS rank. Informal proof. [Original paper](https://doi.org/10.22331/q-2025-02-26-1649)

[ReflectionPositivityCoarseGraining/Proof.md](ReflectionPositivityCoarseGraining/Proof.md) — A two-spin counterexample to the reflection-positivity implication posed in MathOverflow 503899 under its stated channel hypotheses. Informal proof. [Original question](https://mathoverflow.net/questions/503899)

[SymplecticSpectrumPreservers/Proof.md](SymplecticSpectrumPreservers/Proof.md) — Dinov, Problem 4.8. A linear map preserving all covariance symplectic spectra is symplectic or antisymplectic. Finite probes suffice. Informal proof. [Original preprint](https://arxiv.org/html/2607.07851v1)

[SymmetricSubgraphCircuits/Proof.md](SymmetricSubgraphCircuits/Proof.md) — Grochow–Jacob, Open Question 1.11, symmetric-circuit version. Paths rule out an exponent bounded by a constant times pattern treewidth. Informal proof. [Original question](https://arxiv.org/html/2606.26244v2)
<!-- audited-informal-open-problems:end -->

<!-- tensor-and-algebra-open-questions:start -->
[TensorAndAlgebraOpenQuestions/Smoothed-Exact-TI.md](TensorAndAlgebraOpenQuestions/Smoothed-Exact-TI.md) — **Exact smoothed orthogonal and unitary tensor isomorphism (Open Problem 2, Chizewer–Everett–Mithal–Qiao).** Informal proof of polynomial-bit exact decision after arbitrarily small independent rational-grid perturbations.

[TensorAndAlgebraOpenQuestions/Finite-Field-Orthogonal-TI.md](TensorAndAlgebraOpenQuestions/Finite-Field-Orthogonal-TI.md) — **Finite-field orthogonal tensor isomorphism with nonsplit spectra (orthogonal part of Open Problem 4).** Informal algorithm for squarefree marginal spectra and a positive limiting success fraction over each fixed finite field.

[TensorAndAlgebraOpenQuestions/Positive-Characteristic-PC.md](TensorAndAlgebraOpenQuestions/Positive-Characteristic-PC.md) — **Positive-characteristic Polynomial Calculus for matrix isomorphism (partial progress on CCC 2023 Open Question 7.3).** Informal degree bound from indecomposable multiplicities and polynomial expanded size when the relevant base-p digit position is bounded over a fixed field.

[TensorAndAlgebraOpenQuestions/Nonassociative-Test-Algebras.md](TensorAndAlgebraOpenQuestions/Nonassociative-Test-Algebras.md) — **Quadratic-dimensional nonassociative test algebras (partial progress on Mukhopadhyay–Ramya–Shastri, Section 5, Question 2).** Informal proofs of improved upper bounds and a characteristic-two obstruction to the published commutative construction.
<!-- tensor-and-algebra-open-questions:end -->

<!-- manin-bilinear-lean-reduction:start -->
[ManinBilinearReduction/ManinSingleFile.lean](ManinBilinearReduction/ManinSingleFile.lean) — **Manin’s bilinear undecidability conjecture (Conjecture 7.2), provisional Lean formalization.** The single file uses only Mathlib imports. The reduction from number-ring undecidability is Lean-verified, and the provisional endpoint has one explicit placeholder for that arithmetic theorem.
<!-- manin-bilinear-lean-reduction:end -->

<!-- general-position-polynomial-bounds:start -->
[GeneralPositionPolynomialBounds/PROOF.md](GeneralPositionPolynomialBounds/PROOF.md) — **General-position polynomial classifications and root bounds.** Informal proofs answering both balanced complete multipartite classification questions in Rather, arXiv:2603.06930v3, §4. Also proves the sharp minimum root modulus over connected graphs of each order, attained exactly by paths and the four-cycle, and exponential growth of the maximum root modulus.
<!-- general-position-polynomial-bounds:end -->

<!-- mathproofs-crossovers:start -->
[MathProofsCrossovers/PROOF.md](MathProofsCrossovers/PROOF.md) — **Crossovers in tensor isomorphism and binary designs.** Informal proofs of finite-field unitary TI equivalence with ordinary TI (Chen et al., Open Question 1.10), small-Gaussian-noise smoothed orthogonal and unitary TI (Chizewer et al., Open Problem 2), and a classification of minimum-rank bent translation designs (Hyun et al., Open Problem 3). Rules out the direct affine-block extension of Hyun et al. Theorem 6 to all plateaued functions, even with arbitrary block selection and repetitions. Credits the prior complex unitary reduction to Lysikov and Walter. Publication priority remains provisional.
<!-- mathproofs-crossovers:end -->

<!-- sparse-graph-distance-number:start -->
[SparseGraphDistanceNumber/PROOF.md](SparseGraphDistanceNumber/PROOF.md) — **Two bounds for the distance-number of sparse graphs.** An informal proof of Bakhajian and Feldheim's Conjecture 1 gives a uniform bound for fixed treewidth and maximum degree. A separate grid construction answers the bounded-degree question of Carmi, Dujmović, Morin and Wood, giving O(n/√log n) lengths for every fixed degeneracy bound.
<!-- sparse-graph-distance-number:end -->

<!-- rational-unit-distance:start -->
[RationalUnitDistance/PROOF.md](RationalUnitDistance/PROOF.md) — **Unit-distance realizability over the reals and rationals (CG64–CG65).** Resolves both open questions in Schaefer, Cardinal and Miltzow's compendium by proving existential-real completeness in every fixed dimension d ≥ 2 for ordinary and induced unit-distance recognition and for unit linkages. Also proves polynomial-time equivalence between rational polynomial solvability and injective unit-edge realization in ℚ²⁴, even for graphs that realize over ℝ and every ℚₚ. Assuming Glazer's claimed integer definition, rational realization is halting-complete even on a family of bounded pathwidth.
<!-- rational-unit-distance:end -->

<!-- rational-subrings-and-mazur:start -->
[RationalSubringsAndMazur/PROOF.md](RationalSubringsAndMazur/PROOF.md) — **Hilbert's tenth problem on rational subrings and a Cantor-set strengthening of Mazur's conjecture.** Assuming Glazer's claimed definition of ℤ in ℚ, identifies the many-one degrees of solvability over all subrings of ℚ with enumeration degrees of their inverted prime sets, using one fixed smooth degree-eight family. Also strengthens the known refutation of Mazur's 1992 conjecture to continuum many components inside a single real component of a smooth projective variety, with synchronized Cantor limit sets at all completions.
<!-- rational-subrings-and-mazur:end -->

<!-- rational-point-decision:start -->
[RationalPointDecision/PROOF.md](RationalPointDecision/PROOF.md) — **Rational-point decision on smooth hypersurfaces and marked projective varieties (Poonen).** Gives an unconditional equivalence between Hilbert's tenth problem and point existence on smooth affine hypersurfaces over every fixed number field. Over ℚ it also gives an unconditional equivalence with distinguishing exactly one rational point from infinitely many on smooth projective varieties with a supplied point. Assuming Glazer's claimed integer definition, the latter problem is halting-complete in one fixed smooth projective family.
<!-- rational-point-decision:end -->

<!-- diophantine-constant-fields:start -->
[DiophantineConstantFields/PROOF.md](DiophantineConstantFields/PROOF.md) — **Diophantine definitions of constants by rational specialization (Pheidas, AIM Question 4).** Assuming Glazer's claimed definition of ℤ in ℚ, gives one parameter-free definition of the constant field ℚ in every purely transcendental extension of ℚ, and defines the constants in the function field of every ℚ-variety with Zariski-dense rational points. Also records the resulting refutations of Pasten's Conjectures 5.13, 5.14, 5.16, and 5.20 and answers Pheidas's denominator-support question over ℚ.
<!-- diophantine-constant-fields:end -->

<!-- bilinear-diophantine-undecidability:start -->
[BilinearDiophantineUndecidability/PROOF.md](BilinearDiophantineUndecidability/PROOF.md) — **Bilinear Diophantine undecidability (Manin, Conjecture 7.2).** Proves undecidability for integer systems built from any fixed nonzero bilinear map, using Koymans–Pagano's theorem, and completes Manin's classification of extension decidability for simply connected finite targets. Also gives a single smooth projective counterexample to Pasten's Diophantine approximation conjecture over ℚ at every completion, conditional on Glazer's claimed Diophantine definition of ℤ in ℚ.
<!-- bilinear-diophantine-undecidability:end -->

<!-- local-global-r-equivalence:start -->
[LocalGlobalREquivalence/PROOF.md](LocalGlobalREquivalence/PROOF.md) — **Undecidable Local–Global R-Equivalence on One Smooth Projective Variety.** Assuming the integers are Diophantine in the rationals, proves that deciding R-equivalence of two given rational points is halting-complete on a single fixed smooth projective variety. The input pairs lie on rational curves together over every completion. The construction uses a fixed smooth projective family with spherical real fibers whose rational point sets have either exactly two points or infinitely many. AI-assisted informal proof.
<!-- local-global-r-equivalence:end -->

<!-- ternary-rational-nash:start -->
[TernaryRationalNash/PROOF.md](TernaryRationalNash/PROOF.md) — **Rational Nash Equilibria at the Pairwise–Ternary Boundary.** Proves unconditional $\exists\mathbb Q$-completeness for rational equilibrium existence with two actions per player, bounded interaction degree, and a fixed finite alphabet of pointwise zero-sum local payoff tables of arity at most three. Exact Nash equilibrium search is FIXP-complete under the same restrictions. Pairwise games always have a rational equilibrium. Assuming the integers are Diophantine in the rationals, also proves halting-completeness on a fixed-core family of bounded pathwidth and a fixed-graph family with one varying payoff vector. AI-assisted informal proof.
<!-- ternary-rational-nash:end -->

<!-- rational-nash-equilibrium:start -->
[RationalNashEquilibrium/PROOF.md](RationalNashEquilibrium/PROOF.md) — **Rational Nash Equilibrium in Three-Player Zero-Sum Games.** Gives an explicit polynomial-time compactification removing the bounded-witness promise in Berthelsen–Hansen’s reduction, yielding an unconditional $\exists\mathbb Q$-completeness proof. Also gives a conditional halting-completeness result with fixed action sets and two varying pure payoff vectors, assuming Glazer’s Diophantine definition of the integers in the rationals. The hardness classification already appears in the 2024 compendium. AI-assisted informal proof.
<!-- rational-nash-equilibrium:end -->

<!-- ti-sl-midpoint-algorithms:start -->
[SLMidpointAlgorithms/PROOF.md](SLMidpointAlgorithms/PROOF.md) — **Exact midpoint and determinant-coset algorithms for tensor isomorphism.** Gives shared triangular factor elimination, exact unitriangular orbit and midpoint algorithms under explicit hypotheses, and a deterministic ordinary-TI oracle reduction for SL-TI when just one mode has a narrow intrinsic flag. Includes scalar-adjoint primitive families with all modes growing and an oracle-free algorithm for block flag groups with small diagonal images. The unrestricted four-layer midpoint problem remains open. AI-assisted informal proofs with exact finite checks.
<!-- ti-sl-midpoint-algorithms:end -->

<!-- ti-sl-adjoint-multiplicities:start -->
[SLAdjointMultiplicities/PROOF.md](SLAdjointMultiplicities/PROOF.md) — **Determinants on adjoint multiplicity spaces.** A deterministic same-field ordinary tensor isomorphism oracle algorithm computes the transporter determinant coset in time polynomial in L + 2^w over each fixed finite field. Here w is the largest multiplicity whose determinant contribution survives the pair-adjoint corrections. The result handles radicals, nonsplit factors and center-label permutations, and combines with block assembly when the primitive blocks have logarithmic w. Unrestricted primitive SL-TI remains open. AI-assisted informal proof with exact finite checks.
<!-- ti-sl-adjoint-multiplicities:end -->

<!-- ti-sl-four-fronts:start -->
[BalancedQuarticOCI/PROOF.md](BalancedQuarticOCI/PROOF.md) — **TOCI-completeness of a single balanced quartic.** Answers all three explicit completeness cases of Lysikov–Walter Question I.12 (arXiv:2411.04639v2). Two partial traces recover a closed matrix-tag orbit, giving exact reflection of degenerations with dimension doubling. The [product-group extension](BalancedQuarticOCI/PRODUCT-GROUP.md) proves completeness for one bipartite operator and classifies every fixed individually balanced tensor tuple under products of GL groups. The general unbalanced dichotomy remains open.

[SymmetricQuarticOCI/PROOF.md](SymmetricQuarticOCI/PROOF.md) — **TOCI-completeness of one symmetric mixed quartic.** An affirmative answer to Lysikov–Walter Question I.14, with a single tensor in Sym²(W) ⊗ Sym²(W*) and no separate marks. Trace-cancelling internal markers recover the necessary color transfers and lift every contraction invariant. Its implications for I.12 overlap the preceding entry.

[LinearStructureUniversality/PROOF.md](LinearStructureUniversality/PROOF.md) — **Basis-explicit linear-structure universality.** Answers Grochow–Qiao Open Question 7.4 affirmatively for all fixed arities and signatures, over the same field. Makes explicit the application of our prior mixed-system packing and the published FGS compiler to relations, functions, and repeated primal/dual actions. Includes the uniform dense-input extension and the credited prior packing proof. No succinct determinant encoding is claimed.

[SLDeterminantAssembly/PROOF.md](SLDeterminantAssembly/PROOF.md) — **Determinant coset assembly for tensor direct sums.** At every fixed finite field, a deterministic polynomial-time truth-table reduction takes arbitrary SL-TI to SL-TI on concise tensors with local centroid. The exact determinant formula handles matching signs, coordinate changes and deficient modes without a transporter oracle. This closes the block assembly step for the Turing comparison; the primitive reduction to ordinary TI and unrestricted many-one containment remain open.

All four entries are AI-assisted informal proofs, with exact controls and internal reviews. No Lean verification, external validation, or publication-priority claim.
<!-- ti-sl-four-fronts:end -->

<!-- four-target-research-results:start -->
[FractionalBicliqueSeparation/PROOF.md](FractionalBicliqueSeparation/PROOF.md) — **Strict asymptotic fractional biclique cover/partition separation.** An informal all-tensor-powers proof that the Domino has fractional cover number 2 but asymptotic fractional partition number at least 1/2 + sqrt(5/2) > 2. Rules out convergence to 2 discussed by Ghosal–Karrenbauer (SEA 2025, Sections 3–4) and supplies the strict separation missing from their comparison chain; the exact asymptotic value remains open. Includes a complete strictness classification when fractional cover number equals 2, exact controls and internal audits. The integral binary-rank counterexample documented alongside it is Shitov’s prior result, not our discovery.

[MatrixIsomorphismPC/PROOF.md](MatrixIsomorphismPC/PROOF.md) — **Sharp degree-three certificates for matrix conjugacy and congruence.** Informal universal polynomial-size, degree 3 ordinary Polynomial Calculus refutations for nonisomorphic explicit quiver representations and noncongruent labelled matrix tuples in characteristic zero, with stated large-characteristic extensions. Addresses CCC 2023 Open Question 7.3: exact worst-case degree 3 for congruence in every dimension and conjugacy from dimension 4. Includes singular and nonsymmetric matrices; uses endomorphism-algebra block traces and actual degree-3 intertwiner derivations. Congruence unsatisfiability is over the algebraic closure. Unrestricted small characteristic and optimal proof-size complexity remain open.

[QuiverSemistabilityCompression/PROOF.md](QuiverSemistabilityCompression/PROOF.md) — **Reciprocal primitive-core compression.** An exact generic-semistability algorithm and a self-contained classical rank-two branch. The unrestricted binary-dimension question from ICALP 2025 remains open; the numeric core parameter is not silently counted as logarithmic input size.

[SkewTableauxLogspace/PROOF.md](SkewTableauxLogspace/PROOF.md) — **Low-Durfee-rank skew-tableau counting.** An informal positive small-space subtheorem with exact controls. Unrestricted unary skew-SYT Question 5.15 remains open; the proof gives the precise parameter bound.

[CountingLogspacePriorAudit/PROOF.md](CountingLogspacePriorAudit/PROOF.md) — **Credited audit of already-public logspace counting results.** The unary Hermite, principal-Schur and GL2-plethysm FL proof was already posted by fengqiaoqu on 22 October 2026 in [schur-principal-logspace](https://github.com/fengqiaoqu/schur-principal-logspace). Our independent audit found no gap and supplies separate exact diagnostics; explicitly not our discovery. No prior repository code is bundled.

All entries are AI-assisted informal mathematics, not Lean-verified. External human validation and publication priority remain unestablished for the candidate additions.
<!-- four-target-research-results:end -->

<!-- two-complete-results:start -->
[StabilizerCodeLU/PROOF.md](StabilizerCodeLU/PROOF.md) — An informal polynomial-time solution of physical local-unitary equivalence for arbitrary qubit stabilizer codes on the same labelled physical qubits, extending the arbitrary-logical-rank case left outside Zhang’s (2026) graph-state and one-logical-qubit algorithm (arXiv:2610.00527v2, Sections 4.3 and 6). Covers every logical dimension k and constructs exact symbolic local-unitary witnesses, with no supplied axes or CSS promise. Combines minimal-support axis extraction, exact diagonal-orbit compression and paired adjugate flag equations that eliminate the remaining Clifford search. Includes the full proof, attribution, separate AI-worker audits and reproducible exact controls. Physical-qubit permutation search is outside the polynomial-time claim. AI-assisted informal proof; independent human validation, publication priority and Lean formalization remain pending.

[CentralKroneckerAsymptotics/PROOF.md](CentralKroneckerAsymptotics/PROOF.md) — An informal answer to Greta Panova’s Open Problem 6.13 in *Complexity and asymptotics of structure constants* (arXiv:2305.02553): tight asymptotics for the central square-rectangle Kronecker coefficients g((m^m),(m^m),(ceil(m²/2),floor(m²/2))). Proves the leading term (3√3/π)(1 + 1_{m odd})4^m/m^5, with relative correction 1 − 2/m + O(m⁻²), covering both parities, and a near-central window extension. Uses an exact adjacent-difference Fourier integral with global tail bounds; credits the classical Pak–Panova identity and related Melczer–Panova–Pemantle asymptotics. Includes the full proof, internal reviews and portable exact diagnostics. AI-assisted informal proof; independent human validation, publication priority and Lean formalization remain pending.
<!-- two-complete-results:end -->

<!-- matrix-code-conjugacy:start -->
[MatrixCodeConjugacy/PROOF.md](MatrixCodeConjugacy/PROOF.md) — An informal affirmative answer to Problem 1.6 of Li, Li, Qiao, Tao and Wang, *On the average-case complexity landscape for Tensor-Isomorphism-complete problems over finite fields* (arXiv:2604.00591v2): average-case polynomial-time matrix-code conjugacy for arbitrary slice dimension. For every fixed finite field F_q and sufficiently large n, the algorithm succeeds on an Ω(1/q) fraction of uniformly random first n × n × m tensors against every second tensor, including dependent slices; every nonfailure answer is correct and a positive answer includes a conjugator. Combines credited trace-hull and spectral machinery with dimension duality, bounded pair enumeration and a dimension-uniform counting argument. Includes the full proof, explicit binary-runtime analysis and portable exact finite controls. AI-assisted informal proof, internally reviewed; independent human validation, publication priority and Lean formalization remain pending.
<!-- matrix-code-conjugacy:end -->

WhiteBoxPITToFactorization.md — A proposed affirmative answer to the first open question in §7 of Bhattacharjee et al.’s (2025) Closure under factorization from a result of Furstenberg: does efficient white-box polynomial identity testing imply efficient deterministic factorization within restricted algebraic models? Gives a constructive reduction for effectively robust classes, including arithmetic formulas, ordinary commutative branching programs, and constant-depth circuits, over characteristic-zero and sufficiently-large-characteristic fields, retaining the paper’s deterministic univariate-factorization assumption. Computes complete irreducible factorizations with multiplicities and scalar unit; for depth-\(\Delta\) circuits, PIT and output depth are bounded by \(\Delta+c\), with \(c\) absolute. Includes the explicit cluster decoder, adaptive partition algorithm, termination and runtime proofs, and polynomial binary-time consequences over ℚ and fixed number fields; the branching-program implication is credited to Sinhababu–Thierauf (2021). Informal and internally audited, pending independent human validation and full Lean formalization of the extensions.

FourOutcomeTripleCompatibility/FourOutcomeTriple_UniversalSOSCertificate.json — An exact computer-assisted proof of the \((k,n)=(3,4)\) case of Conjecture 10 in Designolle–Farkas, k-fold unbiased measurements and maximal incompatibility (2026). Every triple of four-outcome POVMs in any finite complex dimension has generalized compatibility visibility at least \((1+\cos(\pi/9))/3\), attained by the previously known rank-two triple in dimension eight. Establishes exact attainment at SOS hierarchy level 3 and equality at every higher level, without unbiasedness or rank restrictions. Includes the explicit certificate, proof, and reproducible verifiers checking exact algebraic identities and rigorous Gram-matrix positivity. Computer-assisted informal proof; not yet Lean-formalized.

[ROABPHighPowerRoots/PROOF.md](ROABPHighPowerRoots/PROOF.md) — An informal sufficient result addressing the root question in Section 6 of Andrews et al., *On Closure Properties of Read-Once Oblivious Algebraic Branching Programs* (ITCS 2026): can a power have a small ROABP while its root is hard? Over every characteristic-zero field, if g^d has width w with d ≥ w in a given variable order, then g has width one in that same order and is a scalar times a product of univariate polynomials. Includes a mixed-factor multiplicity versus separation-rank lemma and its Wronskian proof, plus 300 exact rational finite checks. The regime d < w remains open; novelty is unestablished. AI-assisted informal proof, internally reviewed, pending independent human review and Lean formalization.

[BinomialProductDegree/PROOF.md](BinomialProductDegree/PROOF.md) — An informal affirmative answer to the explicit-rational version of Guillaume Lagarde's binomial-product degree question: compute the degree, or detect zero, of a product of rational binomials minus one monomial in deterministic polynomial bit time, with all exponents given in binary. Covers arbitrary signs, zero factors, repeated exponents and exact leading cancellation, using a polynomial-size logarithmic-derivative coefficient bank. Includes the full proof, reference algorithm and 3,000 exact comparison cases plus huge-exponent controls. AI-assisted MathProof work; independent human review, novelty assessment and Lean formalization remain pending.

[HomogeneousCubicVectorialBent/PROOF.md](HomogeneousCubicVectorialBent/PROOF.md) — An informal affirmative answer to Alexandr Polujan's (2021) Open Problem 4.31: do nonquadratic homogeneous vectorial bent functions exist? Gives an explicit homogeneous cubic map from F_2^10 to F_2^2, with all three nonzero components bent, and an infinite direct-sum family in dimensions 10r. Includes the full proof, explicit monomials and two portable exact verifiers checking every truth value, ANF coefficient and Walsh coefficient. AI-assisted MathProof work with separate AI-worker audits; independent human review, novelty assessment and Lean formalization remain pending.

[LinearToSemilinearCodeEquivalence/PROOF.md](LinearToSemilinearCodeEquivalence/PROOF.md) — An informal resolution of the reverse-reduction gap stated in Section VI of Mazumder's (2026) Search-to-Decision Reductions for the Linear and General Code Equivalence Problems. Gives a same-field linear-to-semilinear code-equivalence wrapper of length 5n+10 and dimension k+2, forcing every wrapped witness to have trivial Frobenius. Provides search LCE to decision GCE via the credited existing LCE self-reduction, in polynomial time in n, k and log q. Includes full proofs, AI-worker audits and exact checks; publication priority, human review and Lean formalization remain pending.

[NonprimeCodeToLattice/PROOF.md](NonprimeCodeToLattice/PROOF.md) — An informal answer, at alphabet-polynomial cost, to the nonprime-field LEP-to-lattice-isomorphism question stated by Cheraghchi-Shagrithaya-Veliche (2025) and Horlemann-Mazumder-Schaller-Weger (2026). For every presented finite field F_q, constructs a lattice instance and recovers monomial code witnesses in poly(n,k,q) time, with no original-code distance, hull or genericity promise. Uses an explicit field-descent frame and the credited classical Construction A shortest-vector argument. The stronger uniform poly(n,k,log q) question remains open. Includes full proofs, separate AI-worker audits and portable finite checks; novelty, independent human review and Lean formalization remain pending.

[AffineTensorIsomorphism/PROOF.md](AffineTensorIsomorphism/PROOF.md) — An informal TI-completeness theorem for the standard homogeneous affine groups [[A,b],[0,1]] over every field, addressing the affine-family research direction explicitly proposed in Section 1.5 of Chen-Grochow-Qiao-Tang-Zhang; this is not a numbered-conjecture closure. Proves TI_Aff = TI on arbitrary tensors and extends to growing pointwise-fixed quotient blocks. Reuses and credits the Futorny-Grochow-Sergeichuk / CGQTZ tensor-system compiler. Includes the full proof, separate AI-worker audit and exact stabilizer checks; novelty, human review and Lean formalization remain pending.

[FixedCharacteristicTensorIsomorphism/Proof.md](FixedCharacteristicTensorIsomorphism/Proof.md) — An informal proof of the same-characteristic finite-field clause of Grochow and Qiao's Open Question 7.6: for every fixed prime p, ordinary tensor isomorphism over any two finite fields of characteristic p is equivalent under deterministic polynomial-time many-one reductions, on all inputs. The construction is uniform in the supplied extension degrees and uses classical Frobenius representations with published Futorny–Grochow–Sergeichuk compilation. The other field comparisons and a uniform polynomial bound in log p are not claimed. Includes the full proof, attribution, fresh internal audits and bounded novelty review; publication priority, independent human review and Lean formalization remain pending.

-------------------------------------------
RESOLUTIONS VIA PRIOR WORK (not claimed as our discoveries)

[ClassicalSubdesignFreeDesign16/PROOF.md](ClassicalSubdesignFreeDesign16/PROOF.md) — Records an affirmative answer via classical constructions to the general-design existence clause of Meidl–Polujan–Pott's (2023) concluding Problem 4 / the first part of Polujan's Open Problem 3.69: a simple 2-(16,4,3) design exists without a 2-(16,4,1) subdesign. Construction credit belongs to Martin Glen Oxenham's 1991 finite-geometric cover work; this is NOT claimed as our own discovery or first recognition. We supply the explicit 60-block witness, a three-case hand proof, portable checks and the connection to the later question. The separate vanishing-flat-restricted and realizability questions are not resolved by this example.

-------------------------------------------
MISC PROOFS (RESULTS THAT SEEM SIGNIFICANT BUT DO NOT CLOSE AN EXPLICIT OPEN PROBLEM/CONJECTURE)

<!-- portfolio-audit-extensions:start -->
- **[Thirteen extensions of tensor and quiver isomorphism results](PortfolioAuditExtensions/README.md)** — Audit of ten earlier claims and written proofs on cyclic quiver quotients, determinant-one transport, sharp stabilizer and graph laws, and exact one-sided Polynomial Calculus degrees. Includes one Lean-checked auxiliary identity.
<!-- portfolio-audit-extensions:end -->

<!-- fixed-field-ordinary-four-ti:start -->
- **Ordinary Four-Tensor Isomorphism at Fixed Field Size** ([informal proof](FixedFieldOrdinaryFourTI/PROOF.md), [exact checks](FixedFieldOrdinaryFourTI/check_examples.py)). Answers LLQTW arXiv v2 Problem 1.7 affirmatively. Deterministic polynomial-time recognition over each fixed finite field covers a fraction tending to $1-c(q)^3$ of uniform first inputs, with exact decisions against every second tensor. Handles singular kernel forms and repeated spectra, and gives an $O(n^{4/3})$-dimension objectwise ordinary 3TI reduction on recognized inputs. The all-invertible sector remains open.
<!-- fixed-field-ordinary-four-ti:end -->

<!-- problem18-four-levers:start -->
- **Four Directions from Problem 1.8** ([informal proofs](Problem18FourLevers/PROOFS.md), [Lean block assembly](Problem18FourLevers/BlockOracle.lean), [exact finite checks](Problem18FourLevers/check_examples.py)). Gives a graph encoding with controlled Gram collisions, a positive-density orthogonal search theorem for alternating forms, and a linear-side reduction from ordinary TI to tensors with fixed invertible Grams. The alternating-form result concerns orthogonal masks and does not break ALTEQ. Lean checks the zero-error matching interface for composing partial block decisions.
<!-- problem18-four-levers:end -->

<!-- generic-ordinary-four-ti:start -->
- **High-Coverage Ordinary Four-Tensor Isomorphism** ([informal proof](GenericOrdinaryFourTI/PROOF.md), [exact switch checks](GenericOrdinaryFourTI/check_switches.py)). Transfers the spectral approach of Problem 1.8 to the ordinary general-linear action. For $n\geq37$, a zero-error algorithm decides on at least a $1-16n^4/q$ fraction of uniform first inputs in expected polynomial bit time, with a deterministic algorithm in fixed characteristic. The construction extends to every even tensor order in polynomial dense-input time. The coverage guarantee is for growing fields and leaves the fixed-field LLQTW v2 Problem 1.7 open.
<!-- generic-ordinary-four-ti:end -->

<!-- full-cut-tensor-isomorphism:start -->
- **Full-Cut-Rank Tensor Isomorphism** ([informal proof](FullCutTensorIsomorphism/PROOF.md), [exact marker certificate](FullCutTensorIsomorphism/verify_marker.py)). A linear-side affine reduction embeds unrestricted four-tensor isomorphism in tensors with all pair flattenings invertible and scalar centroid, over characteristic 5 and characteristic zero. The outputs also rule out cyclic covariants and, over fixed finite fields, polynomial-size intrinsic frame lists. This transfers the order-four case of Grochow–Qiao Question 7.8 to a sharply restricted promise.
<!-- full-cut-tensor-isomorphism:end -->

<!-- tensor-frame-recovery:start -->
- **Tensor Frame Recovery and Cyclic Quotients** ([weighted four-tensors](TensorFrameRecovery/PROOFS.md), [cyclic quotient proof](TensorFrameRecovery/CYCLIC-QUOTIENT.md)). Partial progress on Grochow–Qiao Question 7.8. Raw frame recovery compresses the weighted cyclic support to dimension $O(n^{2/3})$ and gives linear dimension for group-table supports under a principal-block criterion. A separate compact quotient method reaches the ambient counting exponent for cyclic covariants with arbitrary payloads, including repeated roots and zero components. Informal proofs.
<!-- tensor-frame-recovery:end -->

<!-- fractional-tensor-order:start -->
- **Fractional-Exponent Tensor Order Reduction** ([informal proofs](FractionalTensorOrder/PROOFS.md), [exact examples](FractionalTensorOrder/check_examples.py)). Progress on Grochow–Qiao Question 7.8. Intrinsic cut supports and centroid blocks improve the balanced reduction on structural promises. Spectral canonization reaches the counting exponent on a checkable class over fixed finite fields, and a finite-point lower bound proves that a single group lift with orbitwise injectivity forces the rounded exponent. The all-input polynomial-time question remains open.
<!-- fractional-tensor-order:end -->

<!-- exact-tree-network-descent:start -->
- **Exact Tree Network Descent** ([overview](ExactTreeNetworkDescent/README.md), [ten informal proofs](ExactTreeNetworkDescent/PROOFS.md)). Exact polynomial-core realization at every minimum edge width over a two-parameter polynomial ring, with a compressed polynomial-time algorithm in the homogeneous case. Dedekind-domain results give a sharp extra-state allowance and ideal-class cancellation. The note credits the classical matrix threshold and distinguishes it from the tree and algorithmic extensions.
<!-- exact-tree-network-descent:end -->

<!-- design-boolean-tool:start -->
**Design Boolean: constructive recognition and reconstruction tool.** [Software, examples and usage](DesignBooleanTool/README.md) implementing our bordered-rank characterization for Open Problem 4 on plateaued-function addition designs. Version 0.2 adds optional native C++ execution and an independently reviewed certificate-first validation argument. On the measured 1024 × 1024 case, full in-memory reconstruction and checking took 11.3 ms versus 366 ms for the SageMath 9.3 adapter; fresh CLI wall time improved from 500 ms to 195 ms. Actual M4RI and GAP DESIGN comparisons, raw samples and limitations are in the [benchmark report](DesignBooleanTool/benchmarks/README.md). These are version-specific adapter measurements, not a current-Sage or state-of-the-art claim. The software passes 34 tests and a 65,536-case structured exhaustive check; the executable and new validation argument are not Lean-verified. Apache-2.0; published examples and mathematical sources are credited in the package.
<!-- design-boolean-tool:end -->

<!-- cross-branch-resolutions:start -->
- **The Missing Complex Hanner Inequality** ([informal proof](CrossBranchResolutions/HANNER.md)) proves the reverse Steinhaus inequality for every finite family of complex Lp functions and 1 ≤ p ≤ 2, resolving the missing range stated by Jenkins–Tkocz. The proof uses an explicit positive-semidefinite regularized Hessian. Independently audited informally; not Lean verified, and publication priority is unconfirmed.
- **A Counterexample to J-Preorder Loewy Monotonicity** ([informal proof](CrossBranchResolutions/LOEWY.md), [exact computational supplement](CrossBranchResolutions/LOEWY-EQUIVALENCE-SUPPLEMENT.md)) refutes Jonsson's Conjecture 43 using connected characteristic-2 algebras with Loewy lengths 5 and 3; tensor powers give arbitrarily large additive violations. The block-theoretic ingredients are established results, not our discoveries. Independently audited informally; not Lean verified, and priority for recognizing the contradiction is unconfirmed.
<!-- cross-branch-resolutions:end -->

<!-- rank-two-geometric-universality:start -->
- **Arithmetic and geometric universality at rank two** ([informal proof](RankTwoGeometricUniversality/PROOF.md)) encodes every affine scheme over Q as a smooth surjective binary rank-two matrix-completion construction, preserving singularities up to smooth variables. Combines local witnesses and smoothing to retain H10(Q)-equivalence even for smooth geometrically integral completion spaces solvable over every completion of Q. Undecidability is conditional; the new strengthening has author audit only, with no Lean certification or established priority.
<!-- rank-two-geometric-universality:end -->

<!-- rank-two-ring-universality:start -->
- **Rank-two matrix completion and tensor universality over rings** ([proofs and scope](RankTwoAndRingUniversality/README.md)) proves binary-entry rank-two completion existentially complete, gives a binary rank-two PSD completion corollary and a fixed-finite-field NP-completeness threshold, extends the finite-free tensor equivalences to arbitrary commutative rings, and gives smaller form-to-tensor reductions in small characteristic. Informal proofs with finite gadget checks; prior rank-three completeness is credited, and novelty qualifications are explicit.
<!-- rank-two-ring-universality:end -->

<!-- tensor-form-questions:start -->
- **Tensor and cubic-form isomorphism questions** ([proofs and scope](TensorFormQuestions/README.md)) gives an arbitrary-base-ring reduction in the finite-free basis model, an explicit six-variable local-to-global counterexample, and an optimal exponent for algebraically equivariant arity reduction. Also explains rational decidability as a credited classical consequence. Informal proofs, with remaining scope and priority qualifications stated.
<!-- tensor-form-questions:end -->

<!-- lean-library-crossovers:start -->
- **Four crossovers from the Lean library and MathProofs** ([informal proofs](LeanLibraryCrossovers/PROOF.md)) refutes Lovett–Zhang Conjecture 37, answers the block-graph general d-position question, resolves Agrawal–Saxena's all-field cubic-form reduction question, and proves Cody–Moore Conjecture 7.6. The note also treats degree padding and smooth quartic point counts.
<!-- lean-library-crossovers:end -->

-------------------------------------------
PROOFS THAT CLOSE AN EXISTING OPEN PROBLEM/CONJECTURE OR IMPROVE A BEST PUBLISHED BOUND:

Problem 18 - First machine-checked solution of LLQTW Problem 1.8: a zero-error average-case polynomial-time algorithm for orthogonal and unitary 3-tensor isomorphism over all finite fields, fully formalized and kernel-verified in Lean 4.

FormulaFactorization.lean - An affirmative answer to the rational arithmetic-formula case of the first open question in §7 of Bhattacharjee, Kumar, Rai, Ramanathan, Saptharishi, and Saraf’s (2025) Closure under factorization from a result of Furstenberg: does efficient deterministic white-box polynomial identity testing imply efficient deterministic factorization within the same algebraic model? Here deterministic polynomial-time PIT for division-free arithmetic formulas over ℚ is formally proved sufficient to compute complete irreducible factorizations as formulas, including multiplicities and the scalar unit. The formalization verifies algorithm execution, exact output encoding, and polynomial runtime in the original binary input size, including coefficient and variable-name bits. Fully Lean-verified in one file importing only Mathlib, with only standard axioms; resolves the rational-formula case, while the branching-program, constant-depth, and other-field variants are outside its scope.

BalancedOrdinaryReduction.lean - Addresses Grochow and Qiao’s Open Question 10.8 on near-optimal reduction from d-tensor isomorphism to three-tensor isomorphism. Over every field, exact isomorphism equivalence and total output dimension O(n^⌈d/3⌉) are formally verified for arbitrary ordered shapes with d ≥ 3 and factor dimensions bounded by n ≥ 2, with an absolute implied constant. This achieves the requested exponent asymptotically as d grows and the counting-bound exponent when 3 divides d; the polynomial-time construction remains a written argument rather than a formally verified running-time theorem. Improves the published dimension exponent from \(\lfloor d/2\rfloor\) to \(\lceil d/3\rceil\), a strict improvement for six factors and every order at least eight: six-way tensors require output dimensions \(O(n^2)\) instead of \(O(n^3)\), and twelve-way tensors require \(O(n^4)\) instead of \(O(n^6)\). Published baseline: https://opus.lib.uts.edu.au/bitstream/10453/189643/2/3717823.3718282.pdf

When three divides \(d\), the reduction attains the finite-field counting lower-bound exponent: uniformly sized inputs can be encoded as ordinary three-tensors with only \(O(n^d)\) output coordinates—linear in the input’s coordinate count—while preserving and reflecting isomorphism exactly. This provides an optimal exponent for infinitely many orders and approaches the optimal exponent as \(d\) grows, addressing Grochow–Qiao’s quantitative order-reduction question.

Lean verifies correctness and the absolute-constant dimension bound over every field, for arbitrary ordered shapes with \(d\ge3\) and factor dimensions bounded by \(n\ge2\); polynomial running time remains a written argument.

PlateauedAdditionDesigns_BorderedRankCharacterization.lean — A self-contained, Mathlib-only answer to Open Problem 4 of Hyun–Kwon–Wang–Wu, Designs, linear codes, plateaued functions, and their interconnections (2026). For every \(r\ge1\) in the nondegenerate parameter range, replaces Theorem 3(iii)’s rank-plus-Reed–Muller embedding condition with the single criterion \(\operatorname{rank}_2\!\begin{pmatrix}M&\mathbf1\\\mathbf1^T&0\end{pmatrix}=m+2\). Proves equivalence with an \(r\)-plateaued addition-design realization having no nonzero linear structures, including the full reconstruction. Also constructs a simple \(2\text{-}(64,28,24)\) design of incidence rank \(9\) showing that the original, unbordered rank condition alone is insufficient already for \(r=1\).

CubicBentSupportCodeDesignAutomorphismGroups.lean — A Mathlib-only formalization answering Open Problem 6 of Hyun–Kwon–Wang–Wu, Designs, linear codes, plateaued functions, and their interconnections (2026) for an infinite family of cubic bent functions with arbitrary quadratic stabilization. The problem asks for simpler, explicit automorphism groups for special bent functions. This proof determines both the full support-code and support-design automorphism groups, replacing Theorem 8’s abstract stabilizer description with an explicit semidirect-product structure, multiplication laws, and exact group orders. It resolves the requested determination for this family—not a classification of all bent functions.

TwoAnchorWalshMUBClassificationAndExtensions.lean - A Mathlib-only proof incorporating the resolution of Open Problem 3.65 in Polujan’s Boolean and Vectorial Functions (2021) and extending it to real Walsh MUB configurations. For vectorial bent maps in the admissible Nyberg range, vanishing-flat design isomorphism, extended-affine equivalence, and arbitrary complex unitary equivalence preserving the computational and Walsh bases individually are equivalent. Constructs the normalized family of \(2^m+1\) real MUBs in dimension \(2^N\), and proves that an additional Walsh-phase basis is unbiased to the family exactly when adjoining its Boolean phase preserves vectorial bentness; the resulting enlarged family explicitly contains the original bases. Subsumes the earlier vanishing-flat classification and Walsh-phase extension proofs. The two-anchor restriction is essential: no unanchored classification or restriction on arbitrary additional complex bases is claimed.

CompleteSevenMUBDegreeFiveParent.lean - A Mathlib-only proof extending the polynomial-parent approach in Designolle’s Most incompatible measurements and sum-of-squares optimisation (2026). Every hypothetical family of seven MUBs in complex dimension six admits an explicit degree-five parent POVM with depolarizing visibility \(56137/184289\) and generalized visibility \(232487/552867\), strictly improving the retained \(4415/14497\) construction. Also proves the exact attained optimum within the common-quadratic odd-sum-of-squares parent class, including finite sums: the largest real root of \(42875\eta^3-12495\eta^2-609\eta+133=0\). The proof establishes the required conditional moments, positivity, normalization, and every marginal from the actual MUB hypotheses. This is a restricted-class optimum—not the optimum over all joint measurements—and does not establish that seven MUBs exist.

FourProjectiveMeasurements_ArbitraryRank_LowerBoundAndRigidity.lean - A proof of the arbitrary-rank four-measurement selected-sum bound, resolving the four-measurement case left open after Theorem 9 of Designolle–Farkas, k-fold unbiased measurements and maximal incompatibility (2026). Covers every outcome count \(n\ge2\) in every positive finite dimension, allowing unequal and zero outcome ranks without assuming unbiasedness. Also proves equality rigidity: attaining the bound forces every subtriple to be algebraically three-fold unbiased.

PairwiseUnbiasedPVMTripleCompatibility.lean — A Mathlib-only proof extending Designolle–Farkas, k-fold unbiased measurements and maximal incompatibility (2026). Every arbitrary-rank triple of pairwise mutually unbiased projective measurements with \(n>0\) outcomes admits an explicit positive normalized parent at generalized visibility \((1+x_n)/3\), where \(x_n\) is the unique positive root of \(n^2x^3-3nx-2=0\). This resolves the pairwise-unbiased special case of Conjecture 10(3,4). For every rank-one MUB triple in dimension \(n\ge3\), the same parent achieves a strictly larger visibility with an explicit, dimension-dependent positive increment, replacing the earlier compactness-only existence result. The proof includes a quantitative flat-unitary inequality and exact sum-of-squares control of all marginal cross terms. All earlier results, including \(x_4=\cos(\pi/9)\), are retained. The unrestricted arbitrary-PVM conjecture and dimension-six MUB existence problem remain open.

PolujanPottV1.lean - An affirmative answer to Polujan-Pott (2021) Open Problem V.1 / Polujan's (2021) Open Problem 3.64: "Can two vectorial bent functions have isomorphic graph translation designs without being EA-equivalent?"

Polujan365.lean - An affirmative answer to Polujan’s (2021) Open Problem 3.65: “For every even \(n\), are two vectorial bent functions EA-equivalent exactly when their vanishing-flat designs are isomorphic?” Here it is proved that vanishing-flat design isomorphism is equivalent to EA-equivalence for all vectorial bent functions in the admissible Nyberg range.

Polujan369.lean - A negative answer to the realizability question in Polujan’s (2021) Open Problem 3.69: “Must a subdesign of a vectorial bent function’s vanishing-flat design, with the parameters expected of an extension, itself arise from such an extension?” Here a six-variable vectorial bent function F: F₂⁶ → F₂² and a 2-(64,4,3) subdesign of VF(F) are formally verified in Lean, together with the impossibility of realizing that subdesign as VF((F,g)) for any Boolean coordinate g. This resolves the realizability question within the admissible Nyberg range; the separate subdesign-existence question is not addressed.

BentAffineOrbit.lean - An affirmative answer to Kudin, Pasalic, Polujan, and Zhang’s (2025) Open Problem 2: “Can one construct EA-inequivalent bent concatenations outside the completed Maiorana–McFarland class using affine rearrangements of one fixed seed?”; here an explicit pair is formally verified in every even dimension N ≥ 8, with distinct linearity indices N/2 − 2 and N/2 − 1, together with an exact rank formula for concatenations from rigid seeds.

PermanentDeterminantalLowerBound_CharZero_AllSizes.lean — A Mathlib-only proof that every size-\(m\) affine determinantal representation of the \(n\times n\) permanent over any characteristic-zero field satisfies \(n^2\le 2m\), strengthened to \(n^2+2\le 2m\) whenever \(n\ge3\). Equivalently, \(\operatorname{dc}(\mathrm{perm}_n)\ge\lceil n^2/2\rceil+1\) for every \(n\ge3\), improving the rounded Mignon–Ressayre (2004) bound by one for both even and odd sizes. Recovers their original theorem as an explicit corollary. This is an additive improvement, not an asymptotic improvement or a separation of VP from VNP; priority relative to subsequent literature remains unverified.

BentDesignRank.lean - A refutation of Hyun, Kwon, Wang, and Wu’s (2026) Open Problem 7: “Do the designs D_{g,h} and TD_h in Theorem 10 always have equal binary ranks?”; here an explicit eight-variable counterexample is formally verified in Lean, satisfying every bent-function and duality hypothesis, with binary ranks 29 and 30 respectively.

MetricRegularBent.lean - An affirmative answer to Meidl, Polujan, and Pott’s (2023) Question 5.16: “Can the set C_F for some (n,m)-bent function F be metrically regular?” Here the code C_q = RM(4,1) + ⟨q⟩ for q = x₁x₂ + x₃x₄ is formally proved equal to its double metric complement. The formalization also verifies that q is extendable by exhibiting g such that q, g, and q + g are all bent. This establishes the requested existence for an extendable (4,1)-bent function; literature priority remains unverified.

DMT17.lean - An affirmative answer to Ding, Munemasa, and Tonchev’s (2019) Conjecture 17: “For each fixed admissible output dimension, does the number of inequivalent codes obtained from vectorial bent functions grow exponentially, with the proportion admitting a two-transitive automorphism group tending to zero?” Here both assertions are formally proved, with the stronger conclusion that even the proportion admitting a transitive automorphism group tends to zero, and quantitative bounds uniform across all admissible output dimensions.

ProductBasisErrorOptimumAndFourMeasurementSpectralBounds.lean — A Mathlib-only proof that four orthonormal product bases in \(\mathbb C^2\otimes\mathbb C^3\), including indirect bases, have minimum total squared unbiasedness error exactly \(2/3\), with explicit attainment and complete classification of all minimizers. Resolves a special case of the arbitrary-rank spectral-bound extension explicitly left open after Designolle–Farkas’s Theorem 9: four projective measurements containing a pairwise mutually unbiased triple, with any fourth PVM. Also proves sharp product-basis minimax corollaries and a strict dimension-six spectral improvement of \(1/583200\). The unrestricted conjecture remains open. Fully Lean-verified using only Mathlib, without placeholders or custom axioms.

FiveIsoentangledETF.lean — A proof that every two-qubit entanglement spectrum admits a five-state equiangular tight frame. Gives an explicit construction spanning product to maximally entangled states, with squared pairwise overlap 1/16 and frame operator (5/4)I. Provides a uniform analytic solution to the existence question explored numerically in Section IV of Wei–Cobucci–Tavakoli, Nonprojective Bell-state measurements (2024).

ETFAllDimensionsAllPurities.lean — A proof that every integer d ≥ 2 admits an equiangular tight frame of d² + 1 normalized bipartite states with any prescribed common reduced purity p ∈ [1/d, 1]. Includes the maximally entangled endpoint, answering the higher-dimensional existence question in Section IX of Wei–Cobucci–Tavakoli’s Nonprojective Bell-state measurements (2024), and extends Section IV’s entanglement-tuning observations to all dimensions at the level of purity.

MaximallyEntangledTightFrame_ExactOneWayPPTOptimum.lean - Proves that every maximally entangled tight frame of \(N\) states in \(\mathbb C^d\otimes\mathbb C^d\), for \(d\ge2\), has exact uniform-prior, single-copy discrimination optimum \(d/N\): an explicit one-way protocol achieves it, and no PPT measurement can exceed it. Includes the exact five-state qubit value \(2/5\), resolving the numerical one-way shortfall reported by Wei–Cobucci–Tavakoli (2024), Section VII.

FiveStateRegularSimplex_TwoCopyGlobalOptimum.lean - Proves that two identical copies of any five-state regular simplex, sampled uniformly, have exact global discrimination optimum \((13+4\sqrt3)/20 \approx 0.9964101615\). Constructs an attaining POVM and proves a matching universal upper bound, giving an exact regular-simplex formulation of the numerical result reported by Wei–Cobucci–Tavakoli (2024), Section VII.

JouxNarayanan54.lean - An affirmative answer to Joux–Narayanan’s Question 5.4: “Does ordinary tensor isomorphism reduce to tensor isomorphism under special-linear transformations?” Here zero-padding each mode from dimension n to 2n is formally proved to preserve and reflect equivalence over every field, for arbitrary input tensors. The proof certifies an explicit coordinate projection with exactly eight times as many output entries, establishing TI ≤ TI_SL.

TIEqTISp.lean - A partial answer to Chen, Grochow, Qiao, Tang, and Zhang (2024)'s Open Question 8: "Which, if any, of TI_O, TI_U, TI_Sp are equal to TI?"; here it is proved that TI = TI_Sp.

TIParStandalone.lean - Resolves the maximal-parabolic case of Chen, Grochow, Qiao, Tang, and Zhang’s (2024) research direction in §1.5: “What are the tensor-isomorphism complexity classes associated with other matrix groups, including parabolic subgroups?”; here TI = TI_Par is proved for the maximal parabolic family P_(n,n) over every field, under coordinate-projection reductions with polynomial output-size bounds. This addresses an explicitly proposed research direction, rather than a numbered open question.

FormTI.lean - A partial answer to Chen, Grochow, Qiao, Tang, and Zhang (2024)’s Open Question 1.11: “What is the complexity of tensor isomorphism restricted to other form-preserving groups, including mixed orthogonal groups and groups preserving forms that are neither symmetric nor skew-symmetric?”; here TI-completeness is proved for seven form-isometry families, including O(n,n), O(3n,n), and families preserving nonsymmetric or degenerate bilinear forms, under coordinate-projection reductions with polynomial output-size bounds.

TStarUnimodality.lean - A complete answer to Iršič, Klavžar, Rus, and Tuite’s (2024) Problem 5.2: “Which thick grids have unimodal general-position polynomials?” For m = min(r,a) and n = max(r,a), non-unimodality holds exactly when m = 2 and n = 8; m = 3 and 11 ≤ n ≤ 17; or m ≥ 4 and 2m + 4 ≤ n ≤ m + (m + 1)(1 + (m − 1)!). The classification is formally verified in Lean for all positive parameters, including the graph-counting formula and every exceptional case; literature priority remains unverified.

FangCounterexample.lean - A refutation of Fang’s (2017) Conjecture 2.9: “Does identical collapse tomography at every vertex imply that a graph is vertex-transitive?”; here a ten-vertex counterexample is formally verified in Lean. The classical Tutte 12-cage also refutes the conjecture, as noted in the file; priority for the explicit refutation remains unverified.

CFR525.lean - An affirmative answer to the CFR(5,25) open instance listed by Rosin’s CPro1 (2025), originating from the Handbook of Combinatorial Designs, §VI.62: “Does a 5 × 25 circular Florentine rectangle exist?” Here an explicit witness is formally verified in Lean, proving F_c(25) ≥ 5. This resolves the existence instance, not the exact value of F_c(25).

-------------------------------------------

Pending formalizations:
* Chizewer, Everett, Mithal, and Qiao (2026) [https://arxiv.org/html/2603.27128v1] — Open Problem 4: “Can average-case polynomial-time algorithms be devised for tensor orthogonal and unitary isomorphism over finite fields?”; also Li, Li, Qiao, Tao, and Wang (2026) [https://arxiv.org/html/2604.00591v1] — Problem 1.8: “Can average-case polynomial-time algorithms be devised for 3-tensor isomorphism over finite fields under orthogonal and unitary group actions?” — Here answered affirmatively for cubical tensors under the standard matrix-isometry actions.


<!-- bivariate-polynomial-rank-separations:start -->
### Bivariate Polynomial Rank Separations via Squared Interpolation (informal)

[Proof](BivariatePolynomialRankSeparations/Proof.md). Proves all three clauses of [De las Cuevas–Klingler–Netzer, Conjecture 46](https://arxiv.org/abs/2109.06680). Squared Lagrange interpolation transfers known matrix rank separations to bivariate real polynomials and preserves ordinary, separable, and SOS-purification ranks exactly.

### Classical-group tensor isomorphism (Lean)

[OrthogonalTIStandalone.lean](OrthogonalTIStandalone.lean) — Orthogonal tensor isomorphism reductions under the stated split-form hypotheses and in characteristic two, with an affine reduction obstruction over ordered fields. Partial progress on Chen–Grochow–Qiao–Tang–Zhang, Open Question 7.1.

[LeviHardnessStandalone.lean](LeviHardnessStandalone.lean) — Tensor isomorphism hardness for five group actions under the file's GL Levi-section hypotheses, with a special-linear instance.

[UnitaryTransporterFibersStandalone.lean](UnitaryTransporterFibersStandalone.lean) — A transporter-fibre equivalence and matching cardinalities for hyperbolic unitary padding, with an isomorphism decision equivalence under the stated Hermitian-form hypotheses.
<!-- bivariate-polynomial-rank-separations:end -->


<!-- concise-tensor-degeneration-depth:start -->
### Quadratic Degeneration Depth on the Concise Tensor Locus (informal)

[Proof](ConciseTensorDegenerationDepth/Proof.md). Constructs quadratic-length strict degeneration chains for ordinary and special-linear tensor isomorphism even when all three flattenings have full rank, an identity slice is fixed, and the entire slice determinant polynomial is constant across the chain. Also constructs actions with closed individual orbits and arbitrarily high difference rank of the orbit relation. The first result strengthens the pencil-chain construction to the concise fixed-determinant setting. Publication priority remains unverified.
<!-- concise-tensor-degeneration-depth:end -->


<!-- kronecker-degeneration-depth:start -->
### Exact Degeneration Depth of Matrix Pencils (informal)

[Proof](KroneckerDegenerationDepth/Proof.md). Computes the longest strict-equivalence degeneration chain for complex square pencils, with exactly n(n+1)/2 steps, and for n × (n+1) pencils, with n(n+1)/2+n steps. A potential on Kronecker data handles all eigenvalues. Also gives the exact special-linear square height and the difference level on fixed finite spectral support. This answers the exact-height question raised in the Depth Hierarchy work. Publication priority remains unverified.
<!-- kronecker-degeneration-depth:end -->


<!-- linear-length-classical-tensor-actions:start -->
### Linear-Length Reductions Between the Five Classical Tensor Actions (informal)

[Proof](LinearLengthClassicalTensorActions/Proof.md). Answers the linear-length question in Chen–Grochow–Qiao–Tang–Zhang, Section 1.5, for standard complex and finite-field unitary groups and standard orthogonal groups. Two rank-marked slices recover each coordinate block by intersection. All five actions are pairwise equivalent via constant-free kernel p-projections with linear side-length blow-up, uniformly over the field. [Original question](https://arxiv.org/html/2306.03135v2#S1.SS5)
<!-- linear-length-classical-tensor-actions:end -->


<!-- arbitrary-tensor-matrix-space-projections:start -->
### Projection Reductions from Arbitrary Tensors to Matrix Spaces (informal)

[Proof](ArbitraryTensorMatrixSpaceProjections/Proof.md). Answers Grochow and Qiao's question in Remark 2.5 of *Tensor Isomorphism-Completeness* for both alternating matrix-space isometry and matrix-space conjugacy. The reductions satisfy all five requested properties on arbitrary 3-tensors over any field, including degenerate tensors, with linear output side lengths. The alternating projection is in the independent alternating coordinates. [Original question](https://doi.org/10.1137/21M1441110)
<!-- arbitrary-tensor-matrix-space-projections:end -->


<!-- determinant-cosets-by-castling:start -->
### Determinant Cosets from Castling and Normalized Matrix Pencils (informal)

[Proof](DeterminantCosetsByCastling/PROOF.md). Computes the joint transporter determinant coset over F3 with ordinary TI decision in time exponential only in the smaller flattening rank or image codimension, and polynomial in the written input size. Includes rank-deficient flattenings and arbitrary stabilizers, with a separate polynomial test for anchored pencils with a squarefree trace operator. Partial progress on Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9. [Original question](https://arxiv.org/html/2306.03135v2#S1.SS5)
<!-- determinant-cosets-by-castling:end -->


<!-- november-14-tensor-results:start -->
### Degree Raising for Form Equivalence (informal)

[Proof](FormDegreeRaising/Proof.md). Resolves the fixed-degree reduction proposed in Appendix A of Grochow and Qiao's *Tensor Isomorphism-Completeness*. The proposed monomial padding works exactly when every nonzero (d-m)-th power is an m-th power. A replacement kernel reduction works over every field for each fixed m < d. [Original question](https://doi.org/10.1137/21M1441110)

### Linear-Length Reductions Between Classical Tensor Actions (informal)

[Proof](FiniteUnitaryLinearLength/Proof.md). Answers the linear-length question in Chen, Grochow, Qiao, Tang and Zhang's Section 1.5 for standard unitary actions over finite fields and over the complex numbers, and standard orthogonal actions over the reals. Fixed couplings and rank markers give reductions in all directions with linear output side lengths. [Original question](https://arxiv.org/html/2306.03135v2#S1.SS5)

### A Single Fully Symmetric Cubic Is TOCI-Complete (informal)

[Proof](SymmetricCubicOCI/Proof.md). Strengthens our earlier answer to Lysikov and Walter's Question I.14. Orbit closure intersection for one fully symmetric tensor under the complex orthogonal group is TOCI-complete in each fixed degree at least three. The reduction packs two unrestricted cubics into a single symmetric cubic using closed marker orbits and the Laplacian splitting. [Original question](https://arxiv.org/html/2411.04639v2#S1.SS4)

### Exact Tensor Isomorphism with Arbitrarily Small Discrete Noise (informal)

[Proof](SmoothedOrthogonalUnitaryTI/Proof.md). Gives a bounded rational-grid version of the exact smoothed decision problem in Chizewer, Everett, Mithal and Qiao's Open Problem 2. The algorithm is deterministic and polynomial in the input bits. With high probability over arbitrarily small noise added to the first tensor, it decides orthogonal or unitary isomorphism for every second tensor. This complements the Gaussian result in [MathProofs Crossovers](MathProofsCrossovers/PROOF.md). [Original question](https://arxiv.org/html/2603.27128v1#S1.SS5)

### Pure-Power Tensor Orbit-Closure Dichotomy (informal)

[Proof](PureTensorOCIDichotomy/Proof.md). Classifies the pure-power single-group part of Lysikov and Walter's Question I.12. For fixed primal and dual maximum orders, orbit closure intersection is TOCI-complete if both orders are at least two and one is at least three. The remaining pure-power cases are in polynomial time over rational or fixed number field coefficients. [Original question](https://arxiv.org/html/2411.04639v2#S1.SS4)

### Classification of Tensor Orbit Closures for One General Linear Group (informal)

[Proof](SingleGroupOCIClassification/Proof.md). Classifies every fixed single-group tensor tuple signature with rational input coordinates into deterministic polynomial-time, EqSLP-complete, or TOCI-complete cases. EqSLP is the zero test for integer straight-line programs and belongs to coRP. This extends the pure-power result to mixed slots and gives the one-group part of Lysikov and Walter's Question I.12 with a separate bit-complexity classification. [Original question](https://arxiv.org/html/2411.04639v2#S1.SS4)
<!-- november-14-tensor-results:end -->


<!-- november-14-frontier-round-two:start -->
### Subcubic Homomorphisms Distinguish Graphs of Adjacency Nullity Two (informal)

[Proof](SubcubicNullityTwo/Proof.md) and [exhaustive C++ verifier](SubcubicNullityTwo/CheckSmallSubcubic.cpp). Answers Maehara's Problem 2 affirmatively. Equal subcubic homomorphism counts imply isomorphism when the adjacency matrix has nullity at most two. The proof uses a tensor splitting theorem to reduce every possible exception to an exact calculation on at most eight vertices. Maehara's nullity-three examples show the bound is sharp. [Original question](https://arxiv.org/html/2610.09042v2#S5)

### Quantum Nonvanishing and Logarithmic Degree for Graph Homomorphisms (informal)

[Proof](BoundedDegreeHomomorphismNonvanishing/Proof.md). Answers Cai and Young's question following Corollary 6.2. For every degree bound of at least two, the equality and adjacency signature family is quantum-nonvanishing exactly when the adjacency matrix is nonsingular. The proof also determines the least adjacency nullity at which degree-$d$ probes can fail to distinguish nonisomorphic graphs for every $d\ge4$. The threshold is $2^d-d-2$. [Original question](https://arxiv.org/html/2509.10991v1#S6.SS1)

### Classification of Tensor Orbit Closures for Products of General Linear Groups (informal)

[Proof](ProductGroupOCIClassification/Proof.md). Answers the three concrete completeness questions in Lysikov and Walter's Question I.12. Every fixed product-group tensor signature on rational inputs gives a problem in P, one equivalent to integer straight-line-program zero testing (EqSLP), or a TOCI-complete problem. This gives a randomized dichotomy and identifies the additional complexity statement required for the deterministic dichotomy. [Original question](https://arxiv.org/html/2411.04639v2#S1.SS4)

### Exponential Sparse Polynomial Calculus Lower Bounds for Tensor Isomorphism (informal)

[Positive characteristic](TensorSparsePCBounds/Proof.md) and [characteristic zero](TensorSparsePCBounds/CharacteristicZero.md). Proves sparse monomial-count lower bounds exponential in the tensor side length for the standard 3-tensor isomorphism equations over every fixed field. The positive-characteristic construction also applies to the standard matrix conjugacy, congruence and equivalence equations. This addresses the lower-bound directions of Galesi, Grochow, Pitassi and She's Open Questions 7.2 and 7.3. [Original questions](https://arxiv.org/html/2305.19320#S7.SS2)

### Orthogonal Tensor Isomorphism with Marginal Multiplicity Two (informal)

[Proof](OrthogonalMultiplicityTwo/Proof.md). Gives a randomized polynomial bit-time algorithm from raw rational tensors of fixed order when every mode Gram eigenspace has dimension at most two, including tensors with arbitrary zeros. This addresses the real orthogonal multiplicity-two case of Chizewer, Everett, Mithal and Qiao's Open Problem 5. [Original question](https://arxiv.org/html/2603.27128v1#S1.SS5)

### Explicit Output Lower Bound for Graph Separating Modules (informal)

[Proof](GrochowUrismanExplicitOutput/Proof.md). Rules out a uniform runtime of $f(d)n^{o(d)}$ for outputting the expanded polynomial lists used in Grochow and Urisman's Theorem 3.1. This answers the sublinear-exponent version of the first part of Open Question 1.10 in that explicit output model. [Original question](https://arxiv.org/html/2606.26244v2)

### Treewidth Alone Cannot Bound Symmetric Subgraph Circuits (informal)

[Proof](GrochowUrismanSymmetricSubgraphCircuits/Proof.md). Answers the symmetric-circuit form of Grochow and Urisman's Open Question 1.11 in the negative. Matchings of treewidth one defeat every size bound of the proposed form, even with an arbitrary pattern-dependent factor. This is a deduction from Dawar, Pago and Seppelt's published classification for sublinear bipartite patterns. [Original question](https://arxiv.org/html/2606.26244v2)
<!-- november-14-frontier-round-two:end -->


<!-- determinant-character-reductions-november-14:start -->
### Every Determinant Character Reduces to Unit-Side SL-TI (informal)

[Proof](SLCharacterNormalization/Proof.md). Gives a deterministic same-field reduction for every prescribed determinant character over each fixed finite field, including when $q-1$ has repeated prime factors. The target is a pair of associative multiplication tensors of equal cubic side length congruent to one modulo $q-1$. The side grows linearly in the sum of the input sides at fixed field size. This restricts the targets needed for the forward direction of Chen, Grochow, Qiao, Tang and Zhang's Open Question 1.9. [Original question](https://arxiv.org/html/2306.03135v2#S1.SS5)

### Determinant Recovery from Paired Bilinear Forms (informal)

[Proof](SLResidualBilinearForms/Proof.md). Gives an exact ordinary-TI construction for anchored branches over each fixed finite field. It reads the determinant on a large residual space through the adjoint algebra of a paired tuple of bilinear forms. The exterior-algebra cost only depends on the dimensions of the simple factors whose determinant contributions survive. Explicit growing families separate this criterion from the earlier successive-radical bound.

### Raw Anchor Recovery from Rank-One Slice Frames (informal)

[Proof](SLRawRankOneAnchors/Proof.md). Gives a deterministic polynomial-time determinant-profile algorithm for a raw pencil class with a large rank-one frame, a bounded-dimensional quotient, and a checkable matrix-generation condition. The proof recovers the frame and generates matched anchors from the original tensors. The class includes growing scalar-adjoint examples up to arbitrary independent basis changes.

### Determinant Characters from Quadratic Pencil Factors (informal)

[Proof](SLQuadraticPencilCharacters/Proof.md). Gives a same-field many-one reduction from SL-TI to ordinary TI over $\mathbb F_3$ on an odd balanced pencil class. The geometric determinant factors have bounded degree and a fixed common field of definition. Two quadratic factors whose matrix ratio has squarefree characteristic polynomial suffice, even with an unbounded number of other factors. The construction recovers the relevant factors and reads the label determinant using the resulting commutative algebra.
<!-- determinant-character-reductions-november-14:end -->


<!-- step-17-determinant-reductions-november-14:start -->
### Determinant Profiles from Bounded-Rank Peirce Frames (informal)

[Proof](SLBoundedRankFrames/Proof.md). Gives a deterministic ordinary-TI Turing reduction for truncated triangular multiplication tensors with a raw bounded-rank slice frame of bounded codimension. The complementary blocks can grow arbitrarily. The algorithm computes the full determinant profile and needs no supplied frames.

### Quadratic Pencil Orientation over Separate Factor Fields (informal)

[Proof](SLSeparateFactorFields/Proof.md). Gives a deterministic same-field many-one reduction for total-determinant-one TI over fixed odd finite fields when the absolute pencil factors have bounded degree and two quadratic factors give a nonsingular denominator and a squarefree ratio. Individual factors may require a common splitting field of superpolynomial degree.

### Determinant Characters from Quadratic Pencils with Repeated Spectrum (informal)

[Proof](SLRepeatedPencilSpectrum/Proof.md). Gives a same-field many-one reduction for a weighted label and matrix determinant character with two quadratic factors. It handles repeated and nilpotent ratios when the contributing primary multiplicity widths are logarithmic and either the factor count is bounded or a one-dimensional residue-field terminal represents the matrix determinant ratio.

### Raw Pfaffian Tests for Tensor Determinant Characters (informal)

[Proof](SLCartanPfaffian/Proof.md). Gives a deterministic same-field many-one reduction for the total determinant under a bounded-degree, bounded-count Pfaffian factor promise. A growing raw family has a polynomial-time filter for all determinant characters, including the weights arising from the triangular multiplication construction.
<!-- step-17-determinant-reductions-november-14:end -->


<!-- tensor-determinant-character-compilers-november-14:start -->
### Determinant Characters from Intrinsic Tensor Summands (informal)

[Proof](SLIntrinsicSummands/Proof.md). Recovers the intrinsic direct summands of a concise tensor and compiles their exact determinant test into one ordinary TI instance when polynomially computed invariant buckets have logarithmic size and the local character tests have many-one reductions. A local-centroid terminal reads the determinant through Jordan-length quotients of an intrinsic principal nilpotent ideal. Omitting optional normalization padding reduces arbitrary tensors to a constant list of concise indecomposable multiplication-tensor character tests.

### Determinant Characters from Singular Anchored Slices (informal)

[Proof](SLSingularAnchorFlags/Proof.md). Gives a single ordinary TI instance for ordered anchored slices when the relevant simple-module widths are logarithmic. It allows singular and rectangular slices and arbitrary finite center degrees. It also recovers the anchor choices from raw inputs in an everywhere-singular family built from left and right Kronecker blocks. High multiplicities of just two such blocks can encode an arbitrary concise prescribed-character instance.

### Raw Tensor Matching from a Tuple of Determinant Factors (informal)

[Proof](SLMatchingDeterminantFactors/Proof.md). Computes the full transporter determinant profile in polynomial time over each fixed odd finite field when the absolute determinant factors have bounded degree and a constant tuple of recovered factors gives a nonsingular rational combination and a logarithmic-dimensional space of relative intertwiners. Additional marks can be defined over separate extension fields. No anchors are supplied. An explicit growing family has scalar stabilizer, no rank-one slice, and only singular quadratic determinant factors.

### Determinant Characters from Radical Symbols of Anchored Pencils (informal)

[Proof](SLRadicalSymbolDeterminants/Proof.md). Builds further module equations from paired anchored slices and a prescribed label quotient map. Extracts the equations through the radical layers and removes unknown scalar shears by a characteristic-power polynomial. A growing example with a nonsemisimple anchor algebra and an unbounded initial active width has new width one.
<!-- tensor-determinant-character-compilers-november-14:end -->


<!-- tensor-scalar-shear-and-singular-reductions-november-14:start -->
### Determinant Cosets from Marked Slice Modules (informal)

[Proof](SLSliceShearCosets/Proof.md). Gives a deterministic polynomial-time algorithm for simultaneous conjugacy of ordered matrix tuples up to independent scalar shifts. It computes all shifts and the exact determinant coset. This closes the marked scalar-shear case for tensor pencils with an invertible anchor and prescribed label quotient. A separate iterative bimodule relaxation gives one ordinary TI instance on broader marked branches under a computable determinant-image or surviving-width condition.

### Exact Determinant Profiles from Singular Quadratic Factors (informal)

[Proof](SLRawSingularFactors/Proof.md). Gives a raw polynomial-time determinant-profile algorithm over each fixed finite field, including even characteristic, under a local determinant-factor and affine-dimension criterion. The pencil may be rectangular or identically singular. Only the indecomposable regular summands supplying the chosen marks need bounded-degree determinant factors.

### Nonadaptive Determinant-Profile Assembly for Intrinsic Tensor Summands (informal)

[Proof](SLParallelSummandAssembly/Proof.md). Assembles the exact determinant profile using O(N) parallel ordinary TI queries for N summands of arbitrary unknown isotypes, given local many-one determinant tests. It also gives a one-instance construction when the number of isotypes or the exact class multiplicities are supplied, and a separate one-instance result when object-wise local tests need only a bounded number of orientation corrections.

### Special-Linear Tensor Isomorphism on Everywhere-Singular Pencils (informal)

[Proof](SLEverywhereSingularPencils/Proof.md). Gives a deterministic same-field many-one equivalence between balanced unit-side multiplication-tensor SL-TI and a raw class of everywhere-singular square pencils. A binary-form marker, ordered Kronecker blocks and determinant-preserving shears implement the reduction in linear mode dimensions at fixed field size. It preserves SL-TI with no supplied anchors.
<!-- tensor-scalar-shear-and-singular-reductions-november-14:end -->


<!-- marked-shears-and-frobenius-determinants-november-14:start -->
### Exact Marked Shears via Quotient Flags and Spectral Shifts (informal)

[Proof](SLMarkedShearAlgorithms/Proof.md). Gives a polynomial-time ordinary-TI Turing reduction for the full determinant profile of any prescribed marked-subspace and label-quotient branch, with arbitrary nonscalar shears. Spectral compression lists at most n feasible scalar shifts on an n-dimensional matrix tuple. It gives oracle-free algorithms for several nonscalar anchor classes.

### Determinant Profiles for Long Nilpotent Anchors (informal)

[Proof](SLLongNilpotentAnchors/Proof.md). Gives an oracle-free polynomial-time determinant-profile algorithm for prescribed branches with a commutative split local anchor algebra, free modules, commuting residual slices, and residual endomorphism quotient a product of base fields. The nilpotence length and radical dimensions are unrestricted.

### Algebra-Isomorphism Determinants from the Frobenius Socle (informal)

[Proof](SLFrobeniusSocle/Proof.md). Uses the right regular module of a Frobenius algebra to read the determinant square from socle norms, with polynomial-time ordinary-TI tests for bounded numbers of simple factors and logarithmic simple matrix sizes. Over any fixed field complementary radical-annihilator filtration cells cancel in pairs, leaving exact determinant tests when the diagonal cells are small or admit the specified alternating forms.

### Determinant-One Isomorphism of Local Frobenius Algebras (informal)

[Proof](SLLocalFrobeniusTwists/Proof.md). Gives a single ordinary TI test for determinant-one isomorphism of every local Frobenius algebra in characteristic two. For odd fields, a square-zero filtration and the residue-field twists of its middle multiplication remove paired determinants, with exact width-free examples over quadratic residue fields.
<!-- marked-shears-and-frobenius-determinants-november-14:end -->


<!-- lean-library-transfers-november-14:start -->
### Raw Determinant Profiles from Rectangular Pencil Components (informal)

[Proof](RectangularPencilDeterminantProfiles/Proof.md). Gives a polynomial-time ordinary-TI Turing reduction for the full determinant profile over every fixed finite field when factors of maximal minors on bounded indecomposable components supply covectors spanning to logarithmic codimension. An explicit growing balanced family over F₃ has identically zero full determinant and only rectangular indecomposable components.

### Eliminating Generic Auxiliary Inputs from Symmetric Arithmetic Circuits (informal)

[Proof](PermanentAuxiliaryInputSymmetrization/Proof.md). Gives a deterministic joint interpolation certificate for deleting many generic dense linear inputs while preserving an invariant polynomial. An exact injection-sum circuit symmetrizes marked-vertex linear inputs without listing their placements. These conclusions apply to the stated circuit representations and give restricted permanent lower bounds.

### Local Zariski Closures and Simultaneous Recurrence over Number Fields (informal)

[Proof](LocalZariskiClosureNumberFields/Proof.md). Uses Faltings and Mordell–Lang to describe local Zariski closures for projective curves and subvarieties of abelian varieties. It proves simultaneous-place recurrence outside a finite exceptional set for dimension-one Diophantine presentations and identifies Mordell–Weil input reusable in the Manin formalization.
<!-- lean-library-transfers-november-14:end -->


<!-- ti-determinant-profiles-literature:start -->
[Tensor Determinant Profiles](TensorDeterminantProfileMethods/PROOF.md) — Partial progress on Chen–Grochow–Qiao–Tang–Zhang, Open Question 1.9. Four informal methods give exact determinant tests on fixed-finite-field classes using unordered pencil factors, Frobenius frames, semisimple derivation envelopes and ordered form tuples. Includes polynomial-size ordinary-TI instances on the stated classes and an adaptive reduction for arbitrary split-factor matches with a small common kernel. Unrestricted SL-TI containment remains open.
<!-- ti-determinant-profiles-literature:end -->


<!-- raw-residue-determinant-tests:start -->
[Determinant Constraints on Raw Residue Tensors](RawResidueDeterminantTests/PROOF.md) — Partial progress on Chen–Grochow–Qiao–Tang–Zhang, Open Question 1.9. Informal proofs of one-instance reductions for intrinsic block graphs, semilinear adjoint fields and radical filtrations under explicit conditions. An additional exact polynomial-time algorithm uses low-rank moments and applies to a growing family with absolutely irreducible determinants and scalar stabilizers. The unrestricted reduction remains open.
<!-- raw-residue-determinant-tests:end -->


<!-- higher-order-measurements-and-algebra:start -->
[Higher-Order Measurements and Algebra](HigherOrderMeasurementsAndAlgebra/PROOF.md) — Four informal answers. Resolves Designolle–Farkas's algebraic versus spectral $k$-fold unbiasedness question and their maximal-eigenspace parent criterion at arbitrary order and rank. Answers Hu–van Melkebeek's Section 5 multilinear sparsity-lifting question with exact width in every ROABP order. Proves Kaygorodov–Martín González–Viruel Conjecture 8 on polynomial-on-residue-classes counts of perfect evolution algebras. A separate note corrects the characteristic-two distribution in the finite-field consequence of their Conjecture 2.
<!-- higher-order-measurements-and-algebra:end -->


<!-- riemann-grochow-transfers:start -->
## Riemann hypotheses and tensor isomorphism

- [Four proof chapters](RiemannGrochowTransfers/RESULTS.md) give squarefree extension-degree variance, joint prime orbit tests, #P-hard exact prime-reduction density, and factorization-free determinant decision for finite-field étale isotopes. The chapters state the separate RH and Dirichlet GRH dependencies. Two Moore determinant identities are audited in Lean.
<!-- riemann-grochow-transfers:end -->


<!-- riemann-grochow-transporters:start -->
### Riemann hypotheses and tensor transporters

[Proofs and verification](RiemannGrochowTransporters/RESULTS.md) for statistical zero knowledge on two complex tensor-isomorphism promises, a finite-prime test with a sharp density bound for square-zero algebras, and a finite-field factoring equivalence for determinant-one transporter search. The individual statements specify their analytic hypotheses. Lean verifies two orbit-masking lemmas.
<!-- riemann-grochow-transporters:end -->


<!-- sl-radical-and-pencils:start -->
## Special-linear tensor isomorphism beyond étale multiplication

- [Radical matrix corners and matrix pencils](SLRadicalAndPencils/RESULTS.md) proves a same-field many-one reduction from special-linear to ordinary tensor isomorphism on a class of associative multiplication isotopes, with a TI-complete subclass of cube-zero radical. It also gives a deterministic polynomial-bit-time algorithm for all two-slice tensors and reductions using finite projective rank loci. The Lean companion independently checks three determinant lemmas.
<!-- sl-radical-and-pencils:end -->


<!-- sl-determinant-obstructions:start -->
## Obstructions to special-linear tensor-isomorphism reductions

- [Determinant gadget obstructions](SLDeterminantObstructions/RESULTS.md) gives a size lower bound for natural determinant-line diagrams, a scalar-absorption obstruction for homogeneous block maps, exact amplification and radical-grade counterexamples, and a tight opaque-query lower bound on matrix pencils. The four obstructions have separate, explicit hypotheses.
<!-- sl-determinant-obstructions:end -->


<!-- sl-classical-equivalences:start -->
## Special-linear tensor isomorphism and classical conjugacy

- [Classical reformulations and implications](SLClassicalEquivalences/RESULTS.md) identifies the fixed-field tensor degree equality over the field of three elements with reduction of alternating-group conjugacy to symmetric-group conjugacy for succinct regular representations of special exponent-three groups. It also gives an oriented group theorem at every fixed odd prime and a determinant-pencil construction over arbitrary finite fields.
<!-- sl-classical-equivalences:end -->


<!-- f3-compact-group-parity:start -->
## Even isomorphism of compact exponent-three groups

- [Finite-field group parity reductions](F3GroupParity/RESULTS.md) gives one ordinary isomorphism comparison for qualifying centroid products and radical probes, deterministic polynomial time for products of local relative genus at most two, and adaptive reductions from logarithmic centers or intrinsic flags. The compact input consists of ordered commutator coefficients over the field of three elements.
<!-- f3-compact-group-parity:end -->


<!-- tisl-hypoworld:start -->
## The special-linear tensor-isomorphism hypoworld

- [Ten equivalent assertions and eighteen conditional consequences](TISLHypoworld/RESULTS.md) links the fixed-field collapse to one-mode orientation, norm constraints over finite extensions, unbounded tensor order, local rings, compact quandles, and determinantal hypersurfaces. It also records conditional transfers for counting, full-coset search, sampling, and representative canonization.
<!-- tisl-hypoworld:end -->


<!-- tisl-two-worlds:start -->
## Comparing the two special-linear tensor-isomorphism worlds

- [Equality, inequality, and limits of specific reductions](TISLTwoWorlds/RESULTS.md) gives finite extension reflection, an exact cube-zero local-ring equivalence, and conditional complexity consequences. It proves a fixed-field opaque query separation with an explicit-input algorithm on the same instances, and a component-count obstruction for extension-compatible constructions.
<!-- tisl-two-worlds:end -->


<!-- tisl-negative-atlas:start -->
## Atlas of the strict special-linear tensor-isomorphism world

- [Inequality atlas and proofs](TISLNegativeAtlas/RESULTS.md) records 78 linked consequences and comparisons for fixed-field determinant-one tensor isomorphism over F3. It includes an unconditional compiler for arbitrary-rank linear constraints on ordinary tensor-isomorphism answers, sharper exact-counting consequences, matrix-space and compact-group equivalences, and finite-field descent theorems. The unrestricted degree question remains open. Two supporting affine identities were checked in Lean.
<!-- tisl-negative-atlas:end -->


<!-- tisl-atlas-expanded:start -->
## Expanded special-linear tensor-isomorphism atlas

- [234-entry inequality atlas](TISLAtlas200/ATLAS.md) adds 156 entries on compact groups, conditional linear and counting compilers, randomized search, and arithmetic descent. It includes a signed tensor Hasse failure in format 4 and a reduction to exponent-nine group orientation. Written proofs and two independently checked supporting Lean lemmas accompany the catalog. The unrestricted fixed-field equality remains open.
<!-- tisl-atlas-expanded:end -->


<!-- tisl-square-zero-closure:start -->
## The square-zero form of the special-linear tensor-isomorphism question

- [Exact missing lemma and consequences](TISLAtlasClosure/RESULTS.md) gives an equivalent one-sign comparison on explicitly presented square-zero matrix spaces, or their compact elementary abelian matrix groups. It proves a sharp tuple threshold and gives structured sufficient classes and counterexamples to proposed shortcuts. The general fixed-field degree question remains open. Three supporting polynomial identities were checked in Lean.
<!-- tisl-square-zero-closure:end -->


<!-- tisl-square-zero-direct:start -->
## Direct reductions for the square-zero orientation problem

- [One-query reductions and the remaining scalar-centroid case](TISLSquareZeroDirect/RESULTS.md) proves that arbitrary repeated centroid blocks can be assembled into one ordinary TI query whenever their local signs can be compiled. It gives explicit local sign compilers and proves an equivalent restriction to scalar-centroid algebras with a split nonsingular slice. The unrestricted comparison remains open. Lean checked the supporting weighted incidence identity.
<!-- tisl-square-zero-direct:end -->


<!-- tisl-cross-worlds:start -->
## Cross-world atlas for special-linear tensor isomorphism

- [Cross-world atlas](TISLCrossWorlds/RESULTS.md) adds 67 technical entries and compares 29 worlds or joint assumptions. It gives a principal-determinant compiler over bounded-depth finite coefficient rings, exact local-ring and residue-field collapse equivalences, a signed ternary-to-ordinary integral reduction, and new algebraic and oracle comparisons. The unrestricted ternary equality remains open. Two supporting identities were independently checked in Lean.
<!-- tisl-cross-worlds:end -->


<!-- tisl-worlds-500:start -->
## Strict ternary tensor isomorphism atlas

- [The 520-entry atlas](TISLWorlds500/RESULTS.md) adds 219 technical entries and compares both branches of 47 premises against the ternary equality and strictness worlds. It includes an oriented boundary promise, mixed-characteristic determinant profiles, a finite-extension transfer to ordinary free polynomial-ring tensors, and quotient-volume compilers. The unrestricted reduction remains open. Lean verified two supporting scalar identities.
<!-- tisl-worlds-500:end -->


<!-- tisl-directional-gap:start -->
## The ternary directional sign-gap promise

- [Directional sign-gap theorem](TISLDirectionalGap/RESULTS.md) proves that either rail of the ordinary-positive directional promise compiles to one ordinary TI query exactly when signed ternary nonisomorphism does. The ordinary nonisomorphism reduction supplies an explicit ordinary witness. It also gives a deterministic algorithm for bounded support rank and an exact witnessed-promise variant. Lean verified four supporting identities.
<!-- tisl-directional-gap:end -->


<!-- directional-sign-fusion:start -->
## Four consequences of the directional sign-gap theorem

- [Directional sign reductions](DirectionalSignFusion/RESULTS.md) encode an ordinary TI Boolean difference in one directional pair with a displayed witness, realize arbitrary finite-field sign gaps by a fixed characteristic-zero localization, give sharp affine-profile query counts, and characterize the two rails on local cube-zero carriers. Lean verified three supporting Boolean identities.
<!-- directional-sign-fusion:end -->


<!-- ternary-gap-castling:start -->
## Directional sign-gap compilation by castling

[Compiler and written correctness proof](TernaryGapCastling/RESULTS.md) for ternary tensor pairs. The polynomial mode covers shrinking flattening kernels and bounded terminal enumerations. An exhaustive option covers arbitrary formats with exponential worst-case time.
<!-- ternary-gap-castling:end -->


<!-- ternary-balanced-gap:start -->
## Balanced ternary directional-gap compiler

[Balanced-core compiler and written proofs](TernaryBalancedGap/RESULTS.md) covering every 3 by 3 by 3 format, centroid summands, truncated-polynomial multiplication tensors of arbitrary dimension and bounded slice-intertwiner spaces. Lean verifies an auxiliary orbit identity. The general polynomial-time case remains open.
<!-- ternary-balanced-gap:end -->


<!-- localization-spectra-ti:start -->
## Localization and directional tensor isomorphism

- [Four localization theorems](LocalizationSpectraTI/RESULTS.md) give programmable spectra for ordinary tensor pairs that agree at all prime localizations, exact symplectic conjugacy transfers, a fixed dimension-two arithmetic carrier, and exact counts of observed residues of global transporters. Lean verified two supporting unit-selection identities.
<!-- localization-spectra-ti:end -->


<!-- grochow-eight:start -->
### Eight answers in tensor isomorphism and invariant theory

[Proofs and verification](GrochowEight/RESULTS.md). The published inversion rule gives constant proof-line degree for tensor nonisomorphism and modular counting. Other results give polynomial-time ordered tuple isometry at residue characteristic two, a uniform odd-residue decision algorithm, exponential single-object invariant-degree lower bounds, and exact degree raising for forms over arbitrary fields.
<!-- grochow-eight:end -->


<!-- grochow-eight-followup:start -->
### Follow-up answers in group isomorphism, proof complexity, and tensors

[Proofs and verification](GrochowEightFollowup/RESULTS.md). The same-prime class reduction extends to the Lazard boundary. The surjective compositional decoder for mixed exponents has an exponential obstruction. The proof-complexity results give sharp linear bounds for positive-characteristic matrix problems and disprove bounded-degree reversal of the original FGS rank markers. Further results address matching polytopes, graph symmetries, weighted homomorphism tests, and tensor networks.
<!-- grochow-eight-followup:end -->


<!-- grochow-eight-third:start -->
### Nine open questions in group algorithms, invariants, and matrix approximation

[Proofs and verification](GrochowEightThird/RESULTS.md). The results give deterministic NC subgroup transversals and minimum faithful actions for Fitting-free permutation groups, polynomial-size symmetric linear proofs of the CFI equations, an extremal classification for prime-cyclic rational invariant fields, and exact answers on Nyström supermodularity, sign approximation, and Schurian intersection.
<!-- grochow-eight-third:end -->


<!-- grochow-eight-fourth:start -->
### Ten open questions in symmetric complexity, invariant theory, and numerical linear algebra

[Proofs and verification](GrochowEightFourth/RESULTS.md). The packet extends the square-symmetric permanent lower bound to every odd characteristic, identifies bounded-generator unique Remak products using fixed-dimensional Weisfeiler–Leman, and gives new results on modular invariant theory, Gaussian matrix-vector query complexity, and volume-sampling variance.
<!-- grochow-eight-fourth:end -->


<!-- grochow-eight-fifth:start -->
### Ten questions in invariant theory, symmetric circuits, and spectral computation

[Proofs and verification](GrochowEightFifth/RESULTS.md). The packet gives a modular family with separating degree four and unbounded field-generation degree, depth-three matrix-symmetric circuits, odd-characteristic lower bounds for the determinant and for undirected squared matching counts, and matrix-vector algorithms for near-extremal eigenvalues. It also includes a restricted class-two reduction for counting group epimorphisms.
<!-- grochow-eight-fifth:end -->


<!-- grochow-eight-sixth:start -->
### Ten answers on invariants, symmetric computation, and numerical linear algebra

[Proofs and verification](GrochowEightSixth/RESULTS.md). The results include a five-point correction to cubic dihedral recovery, generic unitary recovery at degree three, a counterexample to a characteristic-two symmetric determinantal conjecture, an all-characteristic matrix-symmetric circuit separation, and a sharp least-squares confidence law.
<!-- grochow-eight-sixth:end -->


<!-- grochow-eight-seventh:start -->
### Eleven results on symmetric circuits, sketching, and finite group actions

[Proofs and verification](GrochowEightSeventh/RESULTS.md). This packet proves two positive-characteristic separations for symmetric algebraic circuits, relative Frobenius guarantees under small injection failure, sharp modular dihedral moment cutoffs, real orbit-recovery results, and scoped algorithms for group epimorphisms and coset intersection.
<!-- grochow-eight-seventh:end -->


<!-- grochow-eight-eighth:start -->
### Eleven results on permanents, group actions, and numerical linear algebra

[Proofs and verification](GrochowEightEighth/RESULTS.md). The packet gives the exact first obstructed degree for symmetric permanent projection, full-support matrices with vanishing maximal permanents, complete even-polygon characteristic-two moment cutoffs, abelian conjugacy witness recovery, and exact minimum faithful permutation actions for odd-order nilpotent groups.
<!-- grochow-eight-eighth:end -->


<!-- grochow-eight-ninth:start -->
### Ten results on finite group actions, elementary-symmetric circuits, and random Ritz values

[Proofs and verification](GrochowEightNinth/RESULTS.md). The results include uniform NC construction of minimum faithful nilpotent-group actions, NP-complete cubic symmetric recognition over two fixed fields, exact odd-characteristic modular dihedral cutoffs, affine search-to-decision, and uniform normal Ritz conditioning and distribution formulas.
<!-- grochow-eight-ninth:end -->


<!-- grochow-eight-tenth:start -->
### Nine results on odd-order orbit recovery, finite-group algorithms, and spectral separation

[Proofs and verification](GrochowEightTenth/RESULTS.md). This packet proves single-orbit recovery for all finite odd-order orthogonal actions, stable Gram decoding, fixed-parameter cubic recognition, a quartic exact-versus-border separation, constructive algorithms for Hall extensions and scalar-affine conjugacy, and quantitative coordinate spectral separation.
<!-- grochow-eight-tenth:end -->


<!-- grochow-eight-eleventh:start -->
### Eight results on tensor approximation, group actions, and algebraic complexity

[Proofs and verification](GrochowEightEleventh/RESULTS.md). This packet gives a strict tree tensor approximation improvement, refutes Yu's Conjecture A6.2, proves factor closure for VNP over finite-imperfection-degree fields, and proves scoped results on permutation-group algorithms, Gram recovery, dihedral invariants, and sparse product Hamiltonians.
<!-- grochow-eight-eleventh:end -->


<!-- permanental-cauchy-consequences:start -->
### Four theorems on permanental rank and the permanent's singular locus

[Proofs and verification](PermanentalCauchyConsequences/RESULTS.md). This packet refutes the proposed row and column partition description of the permanent's singular locus, proves an exact threshold for removing a row from a maximal permanental ideal, separates Cauchy rank behavior by characteristic, and characterizes the prescribed-column construction through Wronski fibers and elliptic curves.
<!-- permanental-cauchy-consequences:end -->


<!-- tree-tensor-approximation-advances:start -->
### Four results on tree tensor approximation and prescribed bond caps

[Proofs and verification](TreeTensorApproximationAdvances/RESULTS.md). Consecutive two-cut improvements accumulate across a tree, including from compressed input cores. Physical mode compression gives deterministic relative-error approximation at the prescribed caps for fixed parameters, and shared tree cores control the worst channel error with logarithmic bond inflation.
<!-- tree-tensor-approximation-advances:end -->


<!-- diagonal-tensor-local-global:start -->
- [Four local–global theorems for geometrically diagonal tensors](DiagonalTensorLocalGlobal/RESULTS.md) — exponential minimum isomorphism field degree, an optimal signed genus bound for abelian Galois fields, a complete side-four signed classification, and exact signed counts at the side-six ordinary failures.
<!-- diagonal-tensor-local-global:end -->


<!-- symplectic-orbit-advances:start -->
- [Four symplectic orbit-closure advances](SymplecticOrbitAdvances/RESULTS.md) — a dichotomy for fixed tensor tuple formats, TOCI-completeness for one symmetric cubic or alternating three-form, exponential separating degrees, and transfer of normality and rational singularities.
<!-- symplectic-orbit-advances:end -->


<!-- coefficient-ring-advances:start -->
- [Four advances in determinant-constrained tensor isomorphism over coefficient rings](CoefficientRingAdvances/RESULTS.md) — two unbounded-depth principal determinant compilers, exact ordered transporter profiles over arbitrary local rings with fixed residue characteristic, and polynomial three-mode lifting and counting for residue p-groups.
<!-- coefficient-ring-advances:end -->


<!-- affine-conjugacy-advances:start -->
- [Four advances in permutation-group conjugator search](AffineConjugacyAdvances/RESULTS.md) — a polynomial-degree quotient marker, search and full normalizers for polynomial-order groups, arbitrary coupling of nonabelian simple affine complements, and exact affine conjugator counting.
<!-- affine-conjugacy-advances:end -->


<!-- matrix-pc-advances:start -->
- [Matrix Polynomial Calculus advances](MatrixPCAdvances/RESULTS.md) — exact conjugacy, rectangular inverse and weak-rank degrees, plus sharp degree and exponential sparse-size lower bounds for arithmetic noncongruence. Written proofs with Lean checks of supporting lemmas.
<!-- matrix-pc-advances:end -->


<!-- symmetric-circuit-advances:start -->
- [Symmetric permanent and determinant advances](SymmetricCircuitAdvances/RESULTS.md) — exponential lower bounds with only five-label local symmetries, equivariant and border determinant representations, a single-reciprocal symmetric determinant construction, and matching-coefficient orbit bounds. Written proofs with Lean checks of supporting identities.
<!-- symmetric-circuit-advances:end -->


<!-- subgraph-circuit-advances:start -->
- [Symbolic subgraph circuit advances](SubgraphCircuitAdvances/RESULTS.md) — all-field paths-to-clique equivalence, sharp symmetric path bounds, the characteristic split for matchings, and characteristic-two circuits for matching-splittable patterns. Written proofs with Lean checks of supporting identities.
<!-- subgraph-circuit-advances:end -->


<!-- faithful-action-advances:start -->
- [Minimum faithful action advances](FaithfulActionAdvances/RESULTS.md) — a sharp small-orbit threshold for the transitive optimum, a commutator-parameter algorithm, scalar-center coprime extensions, and an exact algorithm for thin central quotients. Written proofs with Lean checks of supporting identities.
<!-- faithful-action-advances:end -->


<!-- orbit-and-group-advances:start -->
- **[Orbit recovery, graph multiplicities, and classical tensor and group algorithms](GrochowOrbitAndGroupAdvances/RESULTS.md)** — Written proofs refute the real one-orbit recovery conjecture, determine sharp concrete recovery counts, and give a quantitative low-degree graph multiplicity bound. The collection also proves the Easdown–Praeger inequality for all finite nilpotency-class-two groups and gives five classical tensor-isomorphism reductions. Three supporting finite checks passed Lean kernel and axiom audits.
<!-- orbit-and-group-advances:end -->


<!-- grochow-catalogue-proofs:start -->
- [Grochow catalogue proofs](GrochowCatalogueProofs/README.md) — 37 catalogue answers by written proof, including fixed-target dihedral epimorphism and compact homomorphism extension. The Lean receipts cover specific supporting lemmas.
<!-- grochow-catalogue-proofs:end -->


<!-- grochow-catalogue-proofs-ii:start -->
- [Grochow catalogue proofs II](GrochowCatalogueProofsII/README.md) — 30 additional catalogue answers, including an exponential monomial-size lower bound for ordinary tensor isomorphism. The Lean receipts cover specific supporting lemmas.
<!-- grochow-catalogue-proofs-ii:end -->


<!-- grochow-catalogue-proofs-iii:start -->
- [Grochow catalogue proofs III](GrochowCatalogueProofsIII/README.md) — 25 additional catalogue entries, including explicit hitting sets for bounded Hasse derivative spaces in fixed finite characteristic. The Lean receipt covers the finite specialization lemma.
<!-- grochow-catalogue-proofs-iii:end -->


<!-- grochow-catalogue-proofs-iv:start -->
- [Grochow catalogue proofs IV](GrochowCatalogueProofsIV/README.md) — 26 additional catalogue entries, including bounded-degree quantum graph isomorphism and semantic set-multilinear identity testing. The Lean receipt covers two supporting contraction inequalities.
<!-- grochow-catalogue-proofs-iv:end -->


<!-- grochow-catalogue-proofs-v:start -->
- [Grochow catalogue proofs V](GrochowCatalogueProofsV/README.md) — 26 additional catalogue entries, including the presented-module tensor reduction over finite rings, sharp random vertex-deck recovery, and a nonsmoothable length-43 fixed algebra. Includes two Lean-checked first-jet identities and an exact rank checker.
<!-- grochow-catalogue-proofs-v:end -->


<!-- grochow-catalogue-proofs-vi:start -->
- [Grochow catalogue proofs VI](GrochowCatalogueProofsVI/README.md) — 26 additional catalogue entries, including the weighted conormal bound for non-squarefree determinant pencils, TOCI-completeness for a single mixed quartic, and two Lean-checked point-constraint identities.
<!-- grochow-catalogue-proofs-vi:end -->


<!-- grochow-catalogue-proofs-vii:start -->
- [Grochow catalogue proofs VII](GrochowCatalogueProofsVII/README.md) — 26 additional catalogue entries, including a quadratic exact-versus-border determinantal gap, the equivariant code partner obstruction, and two Lean-checked identities for repetition codes.
<!-- grochow-catalogue-proofs-vii:end -->


<!-- grochow-catalogue-proofs-viii:start -->
- [Grochow catalogue proofs VIII](GrochowCatalogueProofsVIII/README.md) — 21 additional catalogue entries, including oriented castling for special-linear transport, exact minimum-action counts for finite abelian groups, and two Lean-checked principal congruence identities.
<!-- grochow-catalogue-proofs-viii:end -->


<!-- grochow-catalogue-proofs-ix:start -->
- [Grochow catalogue proofs IX](GrochowCatalogueProofsIX/README.md) — 22 additional catalogue entries, including the sparse quantum-symmetry threshold, binary divided-power tensor ranks, and parallel class-two subgroup intersection.
<!-- grochow-catalogue-proofs-ix:end -->


<!-- grochow-catalogue-proofs-x:start -->
- [Grochow catalogue proofs X](GrochowCatalogueProofsX/README.md) — 24 additional catalogue entries, including special-linear tensor isomorphism in upper rank two, quantum witnesses at coherent multiplicity four, and exact extraspecial complement counts.
<!-- grochow-catalogue-proofs-x:end -->


<!-- even-conjugator-f3:start -->
- [Even conjugators over the ternary field](EvenConjugatorF3/README.md) — One-instance reductions from filtered quadratic relations, intrinsic matrix algebras and output subspaces, with an executable signed comparison for full symmetric-square relations.
<!-- even-conjugator-f3:end -->


<!-- large-relation-even-ti:start -->
- [Large relation spaces and even conjugators](LargeRelationEvenTI/README.md) — Single-instance ternary TI reductions using recovered graphs, incidence parity, hidden tensor factors, and Pfaffian cofactors. Includes a dense raw-input compiler and a Lean-checked incidence theorem.
<!-- large-relation-even-ti:end -->


<!-- frobenius-relation-transport:start -->
- [Determinant-constrained tensor transport through nonsplit quadratic relations](FrobeniusRelationTransport/README.md) — Deterministic recognition, decision, and witnesses for a free-mode class over odd prime fields. Includes ternary sign examples, a repeated-degree refinement, and a Lean-checked coset identity.
<!-- frobenius-relation-transport:end -->


<!-- filtered-tensor-transport:start -->
- [Induction for determinant-constrained tensors](FilteredTensorTransport/README.md) — Two-input-flag transport, exact matrix-factor descent, geometrically monomial kernels, and a last-layer orientation law. Includes two raw ternary solvers and a Lean-checked lift identity.
<!-- filtered-tensor-transport:end -->


<!-- portfolio-top-30:start -->
- [Portfolio top 30](PortfolioTop30/README.md) — ranked proofs, including [four extensions of Manin’s bilinear theorem](PortfolioTop30/ManinExtensions.md) and the [earlier top-ten audit](PortfolioTop30/Top10-Audit.md).
<!-- portfolio-top-30:end -->


<!-- manin-top-20:start -->
- [Top 20 for Fedor Manin](ManinTop20/README.md) — ranked results with [new proofs on open questions in extension, persistence, and mapping degrees](ManinTop20/ManinOpenQuestions.md) and [previous results](ManinTop20/ManinPersistenceAndDegrees.md).
<!-- manin-top-20:end -->


<!-- manin-grochow-crossovers:start -->
- [Top 20 for Joshua Grochow with Manin crossovers](ManinGrochowCrossovers/README.md) — triangulated tensor isomorphism, manifold proof complexity, and exact finite conjugacy separators.
<!-- manin-grochow-crossovers:end -->


<!-- higher-order-universality:start -->
- [Grochow Top 20 with arbitrary-degree universality](HigherOrderUniversality/README.md) — uniform commutative-ring tensor compilation and sharp homotopy complexity in dimension four.
<!-- higher-order-universality:end -->


<!-- universality-consequences:start -->
- [Four higher-order tensor universality consequences](UniversalityConsequences/README.md) — proof complexity, exact transporter schemes, restriction of scalars, and algebraic group actions.
<!-- universality-consequences:end -->


<!-- determinantal-geometry-and-modules:start -->
- [Four proofs in determinantal geometry and module isomorphism](DeterminantalGeometryAndModules/README.md) — sharp uniform sizes, codepth formulas, prescribed nodal coranks, and local–global phenomena.
<!-- determinantal-geometry-and-modules:end -->


<!-- determinantal-tensor-crossovers:start -->
- [Determinantal methods for tensor isomorphism](DeterminantalTensorCrossovers/README.md) — fixed optimal representations, exact determinant reductions, arithmetic genera, and sharp PC degree on matrix multiplication sums.
<!-- determinantal-tensor-crossovers:end -->


<!-- tensor-pc-rank-bounds:start -->
- [Polynomial Calculus degree bounds for structured tensor isomorphism](TensorPCRankBounds/README.md) — Lovitz–Petrov decompositions, thin multiplication, determinantal frames, arbitrary direct sums, and all matrix pencils.
<!-- tensor-pc-rank-bounds:end -->


<!-- four-research-programs:start -->
- [Four research programs](FourResearchPrograms/README.md) — bounded-degree arithmetic traces, infinitesimal tensor stabilizers, phase-average curvature, and degree-constrained SOS ranks.
<!-- four-research-programs:end -->


<!-- four-field-proposals:start -->
- [Four proposed fields of mathematics](FourFieldProposals/README.md) — simultaneous computability, partially observed laws, quantitative witness descent, and geometry of proof obstructions.
<!-- four-field-proposals:end -->


<!-- simultaneous-computability:start -->
- [Simultaneous computability](SimultaneousComputability/README.md) — joint degrees, quadratic integral profiles, infinite field probes, and natural witness transport.
<!-- simultaneous-computability:end -->


<!-- simultaneous-computability-frontier:start -->
- [Quadratic profiles and integral obstructions](SimultaneousComputabilityFrontier/README.md) — density-one simultaneous quadratic realization and fixed-format undecidability beyond étale–Brauer–Manin.
<!-- simultaneous-computability-frontier:end -->


<!-- simultaneous-computability-and-grochow:start -->
- [Simultaneous computability and Grochow's isomorphism questions](SimultaneousComputabilityAndGrochow/README.md) — sharp finite-field matrix proof complexity, tensor extension profiles, joint descent, and exact integral entry degrees.
<!-- simultaneous-computability-and-grochow:end -->


<!-- simultaneous-computability-and-grochow-second:start -->
- [Simultaneous computability and Grochow's isomorphism questions, second pass](SimultaneousComputabilityAndGrochowSecond/README.md) — exact characteristic-two PC degree in a pure Jordan class, joint prime densities, deterministic witness descent, and four-by-four arithmetic pencils.
<!-- simultaneous-computability-and-grochow-second:end -->


<!-- simultaneous-computability-across-fields:start -->
- [Four routes for simultaneous computability](SimultaneousComputabilityAcrossFields/README.md) — exact torsor splitting degrees, arithmetic cohomology profiles, matroid proof complexity, and growing prime windows.
<!-- simultaneous-computability-across-fields:end -->


<!-- simultaneous-computability-bridges:start -->
- [Exact bridges in simultaneous computability](SimultaneousComputabilityBridges/README.md) — modular decision profiles, exact certificate transport, multiplication-tensor witnesses, and ideal principalization.
<!-- simultaneous-computability-bridges:end -->


<!-- simultaneous-computability-label-erasure:start -->
- [All-characteristic label erasure and proof transfer](SimultaneousComputabilityLabelErasure/README.md) — uniform Polynomial Calculus degree, diagram witnesses, arithmetic forms, and IPS transfer.
<!-- simultaneous-computability-label-erasure:end -->


<!-- ordinary-tensor-transfer-fallout:start -->
- [Sharp proof bounds and arithmetic in ordinary tensor isomorphism](OrdinaryTensorTransferFallout/README.md) — tight sparse Polynomial Calculus bounds, extension spectra, and short circuit certificates.
<!-- ordinary-tensor-transfer-fallout:end -->


<!-- geometry-partially-observed-laws:start -->
- [Geometry of partially observed laws](GeometryOfPartiallyObservedLaws/README.md) — exact law profiles, collective curvature failures, adaptive marginal probes, and finite extendibility.
<!-- geometry-partially-observed-laws:end -->


<!-- simultaneous-partially-observed-laws:start -->
- [Simultaneous computability of partially observed laws](SimultaneousPartiallyObservedLaws/README.md) — phase concavity profiles across observations, arithmetic fields, and exact sample sizes.
<!-- simultaneous-partially-observed-laws:end -->


<!-- quasipolynomial-factoring-fallout:start -->
- [Consequences of deterministic quasipolynomial finite-field factoring](QuasipolynomialFactoringFallout/README.md) — transporter search, prescribed determinant counts, extension-degree complexity, and low-degree proof certificates under the stated factoring input where required.
<!-- quasipolynomial-factoring-fallout:end -->


<!-- deterministic-average-case-ti:start -->
- [Deterministic algorithms for finite-field tensor isomorphism](DeterministicAverageCaseTI/README.md) — conditional bounded-mode decisions and extension spectra, factoring-free ordinary even-order witnesses, and deterministic transfers for orthogonal, unitary, and other average-case algorithms.
<!-- deterministic-average-case-ti:end -->


<!-- constructive-tensor-isomorphism:start -->
- [Constructive tensor isomorphism and sparse refutations](ConstructiveTensorIsomorphism/README.md) — explicit bounded-mode and spectral transporters under the factoring premise where specified, unconditional sparse Polynomial Calculus bounds on a recognized class, and exact finite-local-ring lifting.
<!-- constructive-tensor-isomorphism:end -->


<!-- left-to-solve-crossovers-20261128:start -->
- [Left to Solve crossovers](LeftToSolveCrossovers/README.md) — Seven written proof developments on rank-two completion, cellular automata, tensor isomorphism and binary circulants, with Lean checks for selected lemmas and an explicit Fourier hypothesis for the XOR bound.
<!-- left-to-solve-crossovers-20261128:end -->


<!-- left-to-solve-second-batch-20261128:start -->
- [Left to Solve crossovers, second batch](LeftToSolveFusion2/README.md) — Rank-two completion, unitary tensor isomorphism, bounded-class solution groups, and conditional circulant lower bounds.
<!-- left-to-solve-second-batch-20261128:end -->


<!-- boolean-arithmetic-transfer-20261128:start -->
- [From arithmetic lower bounds to Boolean decision circuits](BooleanArithmeticTransfer/README.md) — A direct Hamiltonicity transfer, structured arithmetic compilers, and exact aggregation results with explicit scope.
<!-- boolean-arithmetic-transfer-20261128:end -->


<!-- boolean-arithmetic-transfer2-20261128:start -->
- [Exact arithmetic representations for Hamiltonicity and proof search](BooleanArithmeticTransfer2/README.md) — Determinant and trace compilers, hidden cut rank and orbit aggregation, and exact algebraic proof-search results.
<!-- boolean-arithmetic-transfer2-20261128:end -->


<!-- boolean-arithmetic-transfer5-20261128:start -->
- [Crossing matching cuts, cyclic layers, and exact proof search](BooleanArithmeticTransfer5/README.md) — Directed boundary compression, cyclic layer circuits, adaptive communication, and optimal affine IPS proofs.
<!-- boolean-arithmetic-transfer5-20261128:end -->


<!-- boolean-arithmetic-transfer6-20261128:start -->
- [Optional layer transfers, canonical cuts, and finite-domain proof search](BooleanArithmeticTransfer6/README.md) — Layer skips, unconditional matching-block discovery, sparse exact corrections, and explicit finite-domain refutations.
<!-- boolean-arithmetic-transfer6-20261128:end -->


<!-- robust-rank-verification:start -->
- [Robust rank loss and leading-mode collisions](RobustRankVerification/README.md) — exact two-by-two and directional calibration tests, fixed-shape rank hardness, and a quantitative leading-eigenvalue collision theorem. Written proofs and a rational winding certificate.
<!-- robust-rank-verification:end -->


<!-- manin-geometry-and-constraints:start -->
- [Geometric extension, robust spectra, and integer constraints](ManinGeometryAndConstraints/README.md) — twisted sections, exact covariance tests on boxes, finite-resolution error bounds and bilinear language classifications.
<!-- manin-geometry-and-constraints:end -->


<!-- geometric-completion-classifier:start -->
- [Geometric completion, cup products and computability](GeometricCompletionClassifier/README.md) - a uniform classifier for marked cup polynomials and a universal plane-bundle realization problem on one spin six-manifold.
<!-- geometric-completion-classifier:end -->


<!-- uniform-target-compiler:start -->
- [Uniform target compiler for extension problems](UniformTargetCompiler/README.md) - a written uniform solver-or-halting-reduction construction, with an executable dichotomy for every finite simply connected target of dimension at most two.
<!-- uniform-target-compiler:end -->


<!-- uniform-target-compiler-cp2:start -->
- [Uniform target compiler with projective-plane reductions](UniformTargetCompilerCP2/README.md) - a written uniform solver-or-halting-reduction construction, with direct rational H-space solvers, six-dimensional halting reductions for CP2, and finite geometry extraction for the general hard branch.
<!-- uniform-target-compiler-cp2:end -->


<!-- uniform-target-compiler-number-fields:start -->
- [Uniform target compiler with certified number-field arithmetic](UniformTargetCompilerNumberFields/README.md) - a written extension dichotomy, certified rank-stability search and circuit descent, with a tested cubic-residue halting reduction.
<!-- uniform-target-compiler-number-fields:end -->


<!-- uniform-target-pure-proof:start -->
- [A pure mathematical proof of the uniform extension dichotomy](UniformTargetPureProof/README.md) - the exact dimension threshold for every finite simply connected target, with an unconditional finite bound for the arithmetic search.
<!-- uniform-target-pure-proof:end -->


<!-- virtually-nilpotent-extension:start -->
- [The extension cutoff for finite virtually nilpotent spaces](VirtuallyNilpotentExtension/README.md) - a written classification by a finite nilpotent cover, with a finite-probe solver and uniform halting reductions.
<!-- virtually-nilpotent-extension:end -->


<!-- constrained-lifting:start -->
- [Constrained lifting, smooth immersibility, and the antipodal index](ConstrainedLifting/README.md). Written proofs of codimension-two smooth immersion undecidability in dimensions 6 and 7, the arithmetic classification of the absolute antipodal index in dimension 4, and an effective one-stage lifting theorem.
<!-- constrained-lifting:end -->


<!-- manin-immersion-sign-rank:start -->
- [Codimension-two immersion and the topological sign-rank bound](ManinImmersionSignRank/README.md). Standalone immersion preprint and a sharp partial-matrix index threshold at sign-rank four and five specified signs per row.
<!-- manin-immersion-sign-rank:end -->


<!-- smooth-immersion-cutoff:start -->
- [Sharp smooth immersion cutoff for closed simply connected manifolds](SmoothImmersionCutoff/README.md). In every even codimension c, the decision problem is decidable through dimension 2c + 1 and halting-complete in a fixed homotopy type in every dimension from 2c + 2. Written proof for independent review.
<!-- smooth-immersion-cutoff:end -->


<!-- immersion-cutoff-extensions:start -->
- [Extensions of the sharp smooth immersion cutoff](ImmersionCutoffExtensions/README.md). For any fundamental group the even-codimension cutoff drops to 2c / 2c + 1; embeddability with boundary is halting-complete from dimension 3c + 3; locally flat PL codimension two is halting-complete from dimension 5; polynomial time below 2c and NP-hardness at the first row with fundamental group Z; the two-row case is equivalent to pairs of integral quadratic equations. Written proofs for independent review.
<!-- immersion-cutoff-extensions:end -->


<!-- complexity-phase-diagrams:start -->
- [Complexity phase diagrams](ComplexityPhaseDiagrams/README.md). Multi-parameter families of problems viewed as phase diagrams: the universal laws (convex phases, Lipschitz boundaries that never end, no Gibbs rule), a finite-certificate theorem for well-quasi-ordered parameters, a single-formula criterion via finitely presented symmetries, algebraic versus analytic diagrams for exact and approximate counting, distances between problems, and an atlas of 14 diagrams. Informal, for review.
<!-- complexity-phase-diagrams:end -->


<!-- defect-order-law:start -->
- [The defect-order law](DefectOrderLaw/README.md). Inserting δ defects into a determinant: a unified n^{O(δ)} algorithm (defect = junta degree = b(λ) in Fourier space), the q-adic and 2-adic dials unified, ⊕W[1]-hardness of the q-permanent mod (q+1)^K, six natural FPT counterexamples to the naive law, and a corrected law governed by a free rank (pinned vs summed, one-body vs interacting). Informal, for review.
<!-- defect-order-law:end -->


<!-- extension-lifting-examples:start -->
- [Three examples for the Extension and Lifting Project](ExtensionLiftingExamples/README.md). Informal proofs of a dimension-six smooth lifting cutoff, a dimension-eight NP-complete sign-twisted problem, and fixed relative smooth embedding hardness.
<!-- extension-lifting-examples:end -->


<!-- multilinear-extension-transfer:start -->
- [Multilinear operations in group equations and topological extension](MultilinearExtensionTransfer/README.md). Informal bidirectional reductions, recovery of the interaction and its exact coefficient-quotient classification.
<!-- multilinear-extension-transfer:end -->


<!-- transfers-beyond-multilinearity:start -->
- [Transfers beyond multilinear operations](TransfersBeyondMultilinearity/README.md). Informal proofs of a scalar Presburger-piecewise-polynomial trichotomy, its exact linear-observation invariant, a degree-four Postnikov criterion, and a torsion obstruction to gate recovery.
<!-- transfers-beyond-multilinearity:end -->


<!-- complexity-lens-transfers:start -->
- [The Complexity Lens — four transfer theorems](ComplexityLensTransfers/README.md). Informal proofs for fixed-group and fixed-dimensional linear systems, relative lifting over a base, counting lifts of finite-group quotients, and grammar-defined tensor signatures.
<!-- complexity-lens-transfers:end -->


<!-- complexity-lens-closures:start -->
- [The Complexity Lens — open-problem applications](ComplexityLensClosures/README.md). Informal proofs on finite-group homomorphisms, symmetric tensors, symplectic bundles, sphere mapping counts, and graph incidence groups.
<!-- complexity-lens-closures:end -->


<!-- complexity-lens-group-consequences:start -->
- [The Complexity Lens — finite-group consequences](ComplexityLensGroupConsequences/README.md). An audit and informal proofs for noncentral images, epimorphism testing, and surjective Dijkgraaf–Witten sectors.
<!-- complexity-lens-group-consequences:end -->


<!-- complexity-lens-erh:start -->
- [The Complexity Lens — ERH and Frobenius transfers](ComplexityLensERH/README.md). Informal proofs for prime-index walks, exact local complexity profiles, universal coverage, and local-to-global extension.
<!-- complexity-lens-erh:end -->


<!-- theorem-t-coherent-extension:start -->
- [Coherent extension and the Complexity Lens](TheoremTCoherentExtension/README.md). Written proofs on finite diagrams, quadratic transitions, and the virtually nilpotent extension thresholds.
<!-- theorem-t-coherent-extension:end -->


<!-- complexity-lens-tier-collapse:start -->
- [Complexity Lens tier collapses](ComplexityLensTierCollapse/README.md). Translation atlas, exact quadratic-diagram shape test, finite equivariant cutoff, finite-quotient equations, and bounded-real-fibre SAT transfer.
<!-- complexity-lens-tier-collapse:end -->


<!-- complexity-lens-further-collapses:start -->
- [Further Complexity Lens tier collapses](ComplexityLensFurtherCollapses/README.md). Independent nilpotent equations, weighted quadratic diagrams, specified-base lifting, and graph and real-algebraic reductions for tensor orbits.
<!-- complexity-lens-further-collapses:end -->


<!-- complexity-lens-tensor-crossovers:start -->
- [The Complexity Lens and tensor isomorphism](ComplexityLensTensorCrossovers/README.md). Exact Postnikov and group transporters, rational determinant reductions, local arithmetic profiles, and spectral orbit algorithms.
<!-- complexity-lens-tensor-crossovers:end -->


<!-- tensor-local-slice-transport:start -->
- [Determinant-one tensor isomorphism on a TI-complete family](TensorLocalSliceTransport/DoubleRepetition.md). Two successive multiplicity tests give a same-field many-one reduction for raw tensors. A companion proof computes determinant cosets using graph isomorphism on another class. Both results are informal, with two supporting Lean lemmas.
<!-- tensor-local-slice-transport:end -->


<!-- segre-relation-orientation:start -->
- [Ternary orientation after adjoining Segre quadrics](SegreRelationOrientation/README.md). Informal normal form for the residual determinant, two single-instance reductions, and a Lean-checked exponent identity.
<!-- segre-relation-orientation:end -->


<!-- lens-four-problems:start -->
- [Four problems for the Complexity Lens](LensFourProblems/README.md). Informal proofs on closed 5-manifold immersions and fixed nilpotent retracts, two algorithmic extensions, and a Lean-checked arithmetic lemma.
<!-- lens-four-problems:end -->


<!-- lens-next-four-problems:start -->
- [Graph-incidence minors, border rank, central-radical epimorphisms, and intersective polynomials](LensNextFour/README.md). Written proofs for review, including an exact factor count in degree $15q$ for sufficiently large primes and a Lean-checked divisibility lemma.
<!-- lens-next-four-problems:end -->


<!-- lens-push-four:start -->
- [Four Complexity Lens advances](LensPush/README.md). Sparse code containment, lamplighter systems, graph-incidence minors, and linear Polynomial Calculus bounds for geometric tensor families.
<!-- lens-push-four:end -->


<!-- left-to-solve-sixteen:start -->
- [Sixteen informal solutions to Left to Solve problems](LTS16/README.md). Proofs in operator theory, algebra, topology, number theory, and combinatorics, with sources and a separately audited factorial lemma.
<!-- left-to-solve-sixteen:end -->


<!-- complexity-lens-synthesis:start -->
### Four consequences of the Complexity Lens

[Proofs and verification](ComplexityLensSynthesis/README.md) gives a fixed nilmanifold with a computably enumerable complete retraction problem that splits in two fixed covers of coprime degrees, coNP-completeness of intersectivity from a dense monic polynomial (the coNP upper bound depends on the Cureton–Thorner zero-free strip for Dedekind zeta functions), exact ordinary and special-linear transporter counts on monomial cube-zero multiplication tensors, and a coherent-action theorem for tensor Postnikov spaces. Four written proofs with a Lean-checked determinant identity.
<!-- complexity-lens-synthesis:end -->


<!-- complexity-lens-hexagon:start -->
### Eight Complexity Lens theorems from recent Hexagon papers

[Proofs and source map](ComplexityLensHexagon/README.md) gives written results on generic extension ambiguity, unramified prime spectra, dihedral equations and quotients, congruence-indistinguishable quiver mutation, and tensor factorization, rank additivity, and Galois descent. Each result uses a specified Hexagon theorem. The packet includes a Lean-checked supporting descent identity.
<!-- complexity-lens-hexagon:end -->


<!-- complexity-lens-exact-transfer:start -->
### Exact transfer in the Complexity Lens

[Written proofs and verification scope](ComplexityLensExactTransfer/README.md) give exact tests for preservation of answers, witness classes, and counts. The cases include quiver mutation, nilpotent equations, tensor factorization and transport, finite graph interfaces, and cohomological lifting. The packet includes a Lean-checked additive lifting lemma.
<!-- complexity-lens-exact-transfer:end -->


<!-- complexity-lens-quadratic-collapse:start -->
### Complexity Lens quadratic reductions

[Proofs and scope](ComplexityLensQuadraticCollapse/README.md) give witness-preserving reductions that exclude a Halting-complete tier for Heisenberg equation systems of low residual quadratic rank and four-dimensional sphere extensions of low cup-product rank. A finite-congruence Heisenberg branch is NP-complete, with exact #P-complete residue-class counts. The packet also gives polynomial-time bounded-width tensor division with exact marked counts.
<!-- complexity-lens-quadratic-collapse:end -->


<!-- complexity-lens-isomorphism:start -->
### Graph and tensor isomorphism through the Complexity Lens

[Proofs and scope](ComplexityLensIsomorphism/README.md) give a GI-complete finite-field tensor family inside one geometric orbit per input order, even with constructive isomorphisms over both quadratic and cubic extensions. The packet gives two structural GI regimes for tensors, exact witness and determinant formulas, and exponential graph-size lower bounds for full tensor witness recovery.
<!-- complexity-lens-isomorphism:end -->


<!-- complexity-lens-four-new-areas:start -->
### Four new areas for the Complexity Lens

[Written proofs and scope](ComplexityLensFourNewAreas/README.md) give GI-hardness for even unimodular lattices with identical roots and for distance-eight doubly even codes, polynomial interleaving on bivariate rectangle forests, finite-quotient criteria and Halting-hardness for three-process task synthesis, and a polynomial-to-NP-complete contrast for exact reflection assembly.
<!-- complexity-lens-four-new-areas:end -->


<!-- complexity-lens-glue-algorithms:start -->
### Graph and lattice algorithms from glue

[Written proofs and scope](ComplexityLensGlueAlgorithms/README.md) give polynomial-time canonization for graph families exposed by sparse binary pivots, exact algorithms for structured code glue, and two constructions where GI-hard lattice pairs agree on the full configuration of short vectors up to a growing bound.
<!-- complexity-lens-glue-algorithms:end -->


<!-- complexity-lens-canonical-graph-glue:start -->
### Exposing structured graph glue from the input

[Proofs and scope](ComplexityLensCanonicalGraphGlue/README.md) give polynomial-time graph-isomorphism algorithms from short glue words, sparse symplectic corrections, hidden low-rank perturbations, and selective binary primary partitions. The conditions are stated separately for each family.
<!-- complexity-lens-canonical-graph-glue:end -->


<!-- complexity-lens-high-distance-gi:start -->
### Graph isomorphism on high-distance glue

[Proofs and scope](ComplexityLensHighDistanceGI/README.md) give deterministic reductions from arbitrary graph isomorphism to modularly prime graphs with no glue words below any fixed sublinear power of the graph order. The same inputs can evade the earlier fixed-parameter partition criteria simultaneously.
<!-- complexity-lens-high-distance-gi:end -->


<!-- complexity-lens-further-hexagon-transfers:start -->
### Further Hexagon transfers for the Complexity Lens

[Proofs and scope](ComplexityLensHexagonTransfers/README.md) give exact isomorphism transfers for voltage covers, algorithms for two binary chart families and high-distance circulants, quotient counts for synchronous products, and determinant-constrained quiver and small-mode tensor algorithms.
<!-- complexity-lens-further-hexagon-transfers:end -->


<!-- ternary-tensor-slice-transport:start -->
### Signed ternary transport with ordinary TI queries

[Proofs and scope](TernaryTensorSliceTransport/README.md) recover signed slice maps and exact determinant counts from ordinary TI decisions on intrinsic flagged families. A separate odd-multiplicity core construction gives a one-query reduction on a concise TI-complete family.
<!-- ternary-tensor-slice-transport:end -->


<!-- ternary-tensor-reduction-theorems:start -->
### Reduction theorems for ternary determinant-one tensor isomorphism

[Proofs and scope](TernaryTensorReductionTheorems/README.md) give an exact witness-free decomposition of the general reduction, a constructive centralizer criterion, one-query aggregation theorems, and sharp dimension bounds with matching constructions for uniform determinant attachments.
<!-- ternary-tensor-reduction-theorems:end -->


<!-- ternary-algebra-sign-tests:start -->
### Odd automorphisms and relative orientation over F3

[Proofs and scope](TernaryAlgebraSignTests/README.md) give single ordinary TI queries for determinant signs on structured cube-zero algebras, exact raw centroid and relation tests, and algebras whose least-order odd automorphism has linear order.
<!-- ternary-algebra-sign-tests:end -->


<!-- centroid-ring-orientation:start -->
### Determinant signs of local centroid-ring isomorphisms over F3

[Proofs and scope](CentroidRingOrientation/README.md) give exact ordinary tensor-isomorphism reductions on several raw local-ring classes, including all even-length graded complete intersections and the stated Gorenstein and principal-ideal families. The unrestricted centroid sign tests remain open.
<!-- centroid-ring-orientation:end -->


<!-- centroid-sign-routes:start -->
### Twenty routes to ordinary tensor isomorphism for centroid signs

[Research audit and proofs](CentroidSignRoutes/README.md) give eight main sufficient results for the determinant-sign problem over F3, including seven one-query reductions and one polynomial-query witness algorithm. They include raw cube-zero families with large radical layers. The unrestricted centroid problem remains open.
<!-- centroid-sign-routes:end -->


<!-- centroid-sign-normal-form:start -->
### Centroid determinant signs and a level-algebra normal form

[Research proofs](CentroidSignNormalForm/README.md) reduce arbitrary scalar-residue cube-zero signed comparisons over F3 to a two-dimensional-socle normal form and give exact algorithms under additional hypotheses. The unrestricted ordinary-TI reduction remains open.
<!-- centroid-sign-normal-form:end -->


<!-- grochow-open-question-answers:start -->
- [Answers to questions around Grochow's isomorphism program](GrochowOpenQuestionAnswers/README.md) gives six answers at the stated scopes, including the 243-vertex counterexample to Grochow–Urisman's multiplicity question and a polynomial-space algorithm for maximum free-group solution rank. The notes also give torsion-free 3-manifold counting results and a tractability theorem for nilpotent targets. Written proofs with a replayed verifier for the small-graph minimum.
<!-- grochow-open-question-answers:end -->


<!-- ramanujan-grochow-transfers:start -->
- [Nine Ramanujan–Petersson transfers to the Grochow isomorphism program](RamanujanGrochowTransfers/README.md) applies Axiom's coefficient bound and Frobenius trace comparison to exact graph witnesses, projective conjugacy, framed and unitary tensors, and finite-field transporter counts. The main arguments are written proofs. Lean independently checks one supporting binomial identity.
<!-- ramanujan-grochow-transfers:end -->


<!-- complexity-lens-frobenius-transfers:start -->
- [Nine Ramanujan–Petersson transfers for the Complexity Lens](ComplexityLensFrobeniusTransfers/README.md) gives an exact finite-field witness-count certificate, a cyclic local-to-generic classification, an exact-versus-approximate complexity contrast for marked unitary tensors, a determinant quotient, and exact graph and projective group transport theorems. The nine main proofs are written mathematical proofs.
<!-- complexity-lens-frobenius-transfers:end -->


<!-- complexity-lens-quantum-lattice-transfers:start -->
- [Eight conditional lattice algorithm transfers for the Complexity Lens](ComplexityLensQuantumLatticeTransfers/README.md) gives exact witness and count transfer theorems for directed integral lattice marks, graph glue, cyclotomic Hermitian modules, and shortest and closest vectors, under explicitly separated algorithmic contracts. The eight main proofs are written mathematical proofs.
<!-- complexity-lens-quantum-lattice-transfers:end -->


<!-- complexity-lens-narrow-lattice-transfers:start -->
- [Eight lattice transfers under narrower algorithmic guarantees](ComplexityLensNarrowLatticeTransfers/README.md) gives informal proofs for exact projected flags, compact glue and orientation counts, sparse primal–dual canonization, visible theta terms, and exact local cyclotomic module enumeration under explicit endpoint promises.
<!-- complexity-lens-narrow-lattice-transfers:end -->


<!-- complexity-lens-sharp-crossover:start -->
- [Sharp complexity thresholds and exact transport](ComplexityLensSharpCrossover/README.md) gives ten written crossover results, including the sharp dimension-five threshold for closed smooth manifold extension to the two-sphere, the P / NP-complete / Halting-complete integer matrix-completion rank trichotomy, and exact lattice, tensor, and group transporter theorems.
<!-- complexity-lens-sharp-crossover:end -->


<!-- complexity-lens-crossovers:start -->
### Ten Complexity Lens crossovers

[Proofs and verification](ComplexityLensCrossovers/README.md) include rational determinant-one tensors that encode Graph Isomorphism while becoming equivalent at every completion, GI-hard lattice pairs with identical embedded short configurations through any fixed power below one of the rank, and a c.e.-complete nilmanifold retraction problem that splits after one suspension. Further results give exact Galois profiles, pivot classification, and subgroup detection for torsors and coherent actions. The main theorems have written proofs. Three supporting lemmas passed independent Lean kernel and axiom checks.
<!-- complexity-lens-crossovers:end -->


<!-- complexity-lens-integral-local-global:start -->
### Integral and local Complexity Lens crossovers

[Ten results and proofs](ComplexityLensIntegralLocalGlobal/README.md) include a fixed simply connected eight-manifold with exact sphere-restriction degree spectra, unmarked integral tensors whose graph data depend on the coefficient ring, and GI-hard oriented six-manifold equivalence with matching local cohomology rings. Further results give exact subgroup detection counts, uniform-root lattices, and connected bipartite pivot reductions. The main results have written proofs, with three independently checked Lean lemmas.
<!-- complexity-lens-integral-local-global:end -->


<!-- portfolio-threshold-crossovers:start -->
- [Sphere thresholds, tensor growth, and arithmetic witness transfer](PortfolioThresholdCrossovers/README.md) gives twelve written crossover theorems on sharp even-sphere extension thresholds, asymptotic alternating slice rank, exact primitive-line supports and residue lifts, and smooth locally soluble affine point reductions.
<!-- portfolio-threshold-crossovers:end -->


<!-- bent-function-codes-and-designs:start -->
[Bent-function codes and designs](BentFunctionCodesAndDesigns/README.md) — Written proofs on Ding–Munemasa–Tonchev codes, including a complete classification and count of the 2-transitive classes, a factorial lower bound for minimum-weight designs, vanishing-flat reconstruction for every output dimension, and two explicit answers to follow-on equivalence questions. Includes a Lean certificate for the five-variable permutation counterexample and cites the earlier Lean proof of Conjecture 17.
<!-- bent-function-codes-and-designs:end -->


<!-- unsolved-science-proof-targets-1-4:start -->
### Four Unsolved Science proof targets

- Gesmundo Problem 19, two-slice triangle tensor networks (ARXP-30028). The [proof](UnsolvedScienceProofTargets/01-tensor-network.md) and [single-file Lean formalization](UnsolvedScienceProofTargets/TensorNetworkEquations.lean) give the flattening and binary-divisor characterization and the effective defining minors for every positive pair of bond dimensions, including singular pencils.
- Gesmundo Problem 19, arbitrary tensor network varieties (ARXP-30028). The [unrestricted informal proof](UnsolvedScienceProofTargets/01-tensor-network-unrestricted.md) gives explicit finite defining equations and vanishing-ideal generators for all finite graphs and positive bond and local dimensions. This general part is standard effective implicitization; the substantive new case is the two-slice triangle above.
- Gesmundo Problem 19, arbitrary tensor network varieties (ARXP-30028). The [single-file Lean formalization](UnsolvedScienceProofTargets/UnrestrictedTensorNetworkEquations.lean) verifies the defining equations for finite graphs with positive bond and local dimensions.
- Evolution algebras, Question 10 on nonzero idempotents. The [informal proof](UnsolvedScienceProofTargets/02-evolution-idempotents.md) gives an explicit finite rank test. [Lean](UnsolvedScienceProofTargets/EvolutionIdempotents.lean) checks the exact rank criterion with an input-dependent cutoff. The universal degree bound remains open in Lean.
- Simons Workshop Problem 2.13 on GMRES. The [informal proof](UnsolvedScienceProofTargets/03-simons-gmres.md) constructs a nonsymmetric model with a sharp worst-case iteration count. [Lean](UnsolvedScienceProofTargets/SimonsGMRES.lean) checks that the number of clusters equals the exact worst-case step count for halving the residual. The PDE consistency, Jordan-block length and forward-error estimates remain open in Lean.
- Evolution algebras, Question 31 on abstract automorphism groups. The [informal proof](UnsolvedScienceProofTargets/04-evolution-automorphism-groups.md) excludes the full special linear group in every rank at least two. [Lean](UnsolvedScienceProofTargets/EvolutionAutomorphismGroups.lean) checks the full exclusion by a direct group-theoretic proof.

All four Lean files were checked with Lean 4.33.0 and Mathlib, including independent kernel replay and axiom audits.
<!-- unsolved-science-proof-targets-1-4:end -->


<!-- grochow-four-fronts:start -->
- **[Twelve follow-up theorems on symmetry and equivalence](GrochowFourFronts/README.md)** — Geometric quiver orbit algorithms, Polynomial Calculus transfers over coefficient algebras, cycle-index and subgraph-census reconstruction, and sharp residual tensor stabilizer asymptotics. Written proofs with independently audited Lean identities.
<!-- grochow-four-fronts:end -->


<!-- truncated-tensor-orbits:start -->
- **[Special-linear orbits of truncated polynomial multiplication](TruncatedTensorOrbits/README.md)**. Exact orbit counts and a polynomial-time decision test over finite fields. Written classification, with two independently audited Lean theorems and exhaustive small-field checks.
<!-- truncated-tensor-orbits:end -->


<!-- coupled-tensor-determinants:start -->
- **[Coupled determinant classes for tensor isomorphism](CoupledTensorDeterminants/README.md)**. Exact orbit splitting for rectangular multiplication, a field-independent determinant correction, and a one-query reduction for a split local algebra class. Written proofs and an independently audited Lean identity.
<!-- coupled-tensor-determinants:end -->


<!-- primary-tensor-comparisons:start -->
- **[Prime-power comparisons for special-linear tensor isomorphism](PrimaryTensorComparisons/README.md)**. All-input localization over each fixed finite field, with seven comparisons over the ternary field, an explicit cubic construction, and a sufficient ordinary-TI test for multiplication algebras. The unrestricted equality remains open.
<!-- primary-tensor-comparisons:end -->


<!-- cyclic-pairing-orientation:start -->
- **[Reading tensor orientation from three coupled pairings](CyclicPairingOrientation/README.md)**. A deterministic one-instance reduction to ordinary TI on a recognizable large-mode family over the ternary field. Written proof checked by hand. The unrestricted question remains open.
<!-- cyclic-pairing-orientation:end -->


<!-- intrinsic-tensor-orientation:start -->
- **[An intrinsic paired form for special-linear tensor isomorphism](IntrinsicTensorOrientation/README.md)**. A sign-preserving normal form for every ternary three-tensor and an exact signed algorithm for bounded Frobenius-orbit counts. Written proofs. The unrestricted reduction to ordinary TI remains open.
<!-- intrinsic-tensor-orientation:end -->


<!-- jordan-and-sparse-tensor-orientation:start -->
- **[Jordan quotients and sparse kernels in signed tensor isomorphism](JordanAndSparseTensorOrientation/README.md)**. A one-instance ordinary TI reduction for cyclic pairings with small odd Jordan multiplicities and a graph-isomorphism reduction for sparse contraction kernels. Written proofs. The unrestricted ternary question remains open.
<!-- jordan-and-sparse-tensor-orientation:end -->


<!-- rational-pencil-orientation:start -->
- **[Polynomial radicals and coupled determinant readouts](RationalPencilOrientation/README.md)**. Ordinary TI reductions using two cyclic calibrations, long field blocks with short anchors, and the overlap of two algebra relations. Written proofs. The unrestricted ternary question remains open.
<!-- rational-pencil-orientation:end -->


<!-- cyclic-congruence-orientation:start -->
- **[Quadratic slices and exact determinant characters](CyclicCongruenceOrientation/README.md)**. Hand proofs of ordinary TI reductions over F₃ using quadratic slices, ordered congruence, matrix multiplication slice algebras, intrinsic quotient factors, square-zero actions, and intersections of relations. The unrestricted reduction remains open.
<!-- cyclic-congruence-orientation:end -->


<!-- rademacher-hanner-four:start -->
- **[Rademacher Hanner inequality for four functions](RademacherHannerFour/)** — Proof for both missing exponent ranges, with two exact polynomial certificate checkers, the equality cases, and a Lean audit of two algebraic lemmas.
<!-- rademacher-hanner-four:end -->


<!-- rademacher-hanner-extensions:start -->
- **[Rademacher Hanner inequalities for five and more signs](RademacherHannerExtensions/)** — Unrestricted five-sign comparison for p ≥ 23/8, an explicit exponent interval for each finite length, and exact five-sign coefficient certificates in both missing ranges. Includes analytic proofs and a Lean audit of the tangent integration step.
<!-- rademacher-hanner-extensions:end -->


<!-- rational-diophantine-pl-embedding:start -->
- [Rational Diophantine hardness of PL embeddability](RationalDiophantinePLEmbedding/README.md) — a polynomial-time hardness reduction in the stated range and a signed-quadratic special case in dimension seven.
<!-- rational-diophantine-pl-embedding:end -->


<!-- rademacher-hanner-uniform:start -->
- **[Rademacher Hanner bounds uniform in the number of signs](RademacherHannerUniform/)** — An unrestricted absolute interval below p = 3, explicit sufficient amplitude cones in both missing ranges, and Lean-checked integer inequalities for the rational margins.
<!-- rademacher-hanner-uniform:end -->


<!-- priority-proof-extensions:start -->
- [Extensions to the MathProofs priority proofs](PriorityProofExtensions/README.md) — cup-polynomial extension, rank-two completion over imaginary quadratic orders, rational hardness at (4,7) and (5,7), the conditional reverse reduction, and larger Hanner exponent intervals.
<!-- priority-proof-extensions:end -->


<!-- rademacher-hanner-moment-bounds:start -->
- **[Rademacher Hanner inequalities from sharp Khintchine bounds](RademacherHannerMomentBounds/)** — The unrestricted comparison for every finite length at p ≥ 2.587, lower-range cancellation and integer amplitude cones, binary–ternary equal merges, and a wider five-sign certificate. Exact rational replays and auxiliary Lean audits are included.
<!-- rademacher-hanner-moment-bounds:end -->


<!-- priority-proofs-second-round:start -->
- [Priority proofs, second round](PriorityProofsSecondRound/README.md) — codimension-two embedding hardness, mixed cup-polynomial extension, projective rational points, quadratic-order completion, rational separability, and five- and six-sign Hanner bounds.
<!-- priority-proofs-second-round:end -->


<!-- product-lipschitz-persistence:start -->
- **[Uniform Lipschitz persistence on products](ProductLipschitzPersistence/)** — Written linear filling bounds in every homological degree, uniform across mapping components. The results cover non-scalable homogeneous targets under explicit conditions and the nine-dimensional product with a nonzero rational Whitehead product. An auxiliary Lean check covers minimal-model degree and cocycle coordinates.
<!-- product-lipschitz-persistence:end -->


<!-- grochow-universe-advances:start -->
- **[Tensor ranks, isomorphism, and algebraic proof complexity](GrochowUniverseAdvances/)** — Two rank-comparison questions, exact four-block border gaps, form-preserving fixed-slice algorithms, sparse pencil refutations, and graph separation and reconstruction. Written proofs with supporting Lean identities and exact graph controls.
<!-- grochow-universe-advances:end -->


<!-- grochow-universe-second-round:start -->
[Grochow research proofs, second round](GrochowUniverseSecondRound/README.md) covers polynomial sparse PC+INV for all geometric matrix pencils, real orbit-closure intersection with fixed noncompact shared slices, exact strength of the five-block determinant examples, invariant separation on monotone host classes, and decoding binary quadratic graphs. Written proofs with Lean-checked incidence arithmetic.
<!-- grochow-universe-second-round:end -->


<!-- grochow-universe-third-round:start -->
[Grochow research proofs, third round](GrochowUniverseThirdRound/README.md) covers directed real orbit-closure membership, arithmetic matrix-pencil refutations, affine polar graph decoding, low-degree graph modules on twin-width hosts, simultaneous rank-drop equations, and an exact rank formula for quadratically paired quartics. Written proofs with Lean-checked incidence arithmetic.
<!-- grochow-universe-third-round:end -->


<!-- grochow-universe-fourth-round:start -->
[Grochow research proofs, fourth round](GrochowUniverseFourthRound/README.md) covers constructive real pencil and formed orbit degenerations, deterministic arithmetic IPS certificate construction, robust affine polar graph decoding and sharp binary thresholds, and exact ranks of complete triples and higher-order distinctness tensors. Written proofs with Lean-checked contraction arithmetic.
<!-- grochow-universe-fourth-round:end -->


<!-- grochow-universe-fifth-round:start -->
[Grochow research proofs, fifth round](GrochowUniverseFifthRound/README.md) covers exact real and rational pencil degenerations at fixed normal rank, rank drops for split spectra, prescribed-determinant circuit IPS, binary affine polar decoding with balanced erasures, and stabilized distinctness tensor ranks in positive characteristic. Written proofs with Lean-checked supporting identities.
<!-- grochow-universe-fifth-round:end -->


<!-- toric-jet-determinants:start -->
- [Toric jet determinants and finite Weil transforms](ToricJetDeterminants/README.md). Exact Smith factors, Hermite prime-power determinants and one-sided ERH/finite-order Hecke GRH criteria, plus an integral finite Weil comparison. Lean verifies the arithmetic-function recovery identities.
<!-- toric-jet-determinants:end -->


<!-- left-to-solve-proof-crossovers-20261201:start -->
- [Left to Solve proof crossovers](LeftToSolveProofCrossovers20261201/README.md) — Nine written proofs on virtually nilpotent extension, exact proof degree, nilpotent generator unranking, isoentangled bases, and product-code repair, with Lean-checked algebraic results for the repair theorems.
<!-- left-to-solve-proof-crossovers-20261201:end -->


<!-- grochow-four-frontier-20261202:start -->
- [Four Grochow research proofs](GrochowFourFrontier/README.md). Complete real strict degeneration criteria across positive normal-rank drops and exact distinctness ranks at order p plus three in every odd characteristic, with sufficient criteria for quartic partition decompositions and uniform sparse finite-field pencil refutations. Written proofs and exact finite replays.
<!-- grochow-four-frontier-20261202:end -->


<!-- grochow-quartics-pencils-20261202:start -->
- [Four-block quartics and arithmetic matrix pencils](GrochowQuarticsAndPencils/README.md). Two sufficient criteria for ordinary quartic partition rank and a linear characteristic bound for expanded sparse refutations of negative two-slice instances. Written proofs, exact finite controls and a Lean-checked graph lemma.
<!-- grochow-quartics-pencils-20261202:end -->


<!-- tensor-extension-group-factors-20261202:start -->
- [Tensor extension degrees and group factor algorithms](TensorExtensionAndGroupFactors/README.md). Deterministic polynomial-time ordinary tensor isomorphism over binary-specified finite extensions at every fixed slice count, with new modular tensor-factor and group epimorphism theorems. Written proofs, exact finite controls and two Lean-checked group identities.
<!-- tensor-extension-group-factors-20261202:end -->


<!-- determinant-code-tensor-routes-20261202:start -->
- [Determinant recovery, code lattices, and tensor flattenings](DeterminantCodeAndTensorRoutes/README.md). Deterministic affine determinant recovery with formal PIT in every fixed characteristic, uniform code-to-lattice reductions, a sharp even-dimensional Koszul ceiling, and modular semisimple Lie graph encodings. Written proofs, exact finite controls and Lean coefficient identities.
<!-- determinant-code-tensor-routes-20261202:end -->


<!-- sparse-conjugacy-combinatorial-bounds-20261202:start -->
- [Sparse conjugacy, determinant cuts, polar decoding, and matching projections](SparseConjugacyAndCombinatorialBounds/README.md). Near-quartic dense conjugacy cases, a complete optimal det5 partition decomposition classification, improved ternary polar graph decoding, and lower bounds for repeated-label Boolean matching projections. Written proofs, exact finite controls and Lean identities.
<!-- sparse-conjugacy-combinatorial-bounds-20261202:end -->


<!-- determinant-strength-recognition-20261202:start -->
- [Determinant strength, proof degree, and recognition algorithms](DeterminantStrengthAndRecognition/README.md). A determinant strength lower bound, linear-degree refutations for orthogonal multiplication blocks, logspace membership for unbounded nuclear towers with summable log sizes, and one-sided recognition of affine nets. Written proofs, finite controls and Lean identities.
<!-- determinant-strength-recognition-20261202:end -->


<!-- invariant-subspace-crossovers:start -->
[Invariant-subspace crossovers](InvariantSubspaceCrossovers/README.md) proves density of transitive quasinilpotent generators in simple AF algebras, projective-scheme universality near diagonal operator pairs, tracial moment and visibility extensions, and exact rational block-degeneration results. Written proofs with independently Lean-checked finite algebra lemmas.
<!-- invariant-subspace-crossovers:end -->


<!-- matrix-trace-identities:start -->
- [Trace identities for pairs of idempotent matrices](MatrixTraceIdentities/IdempotentTraceIdentities.lean) and [bounded integer combinations with prescribed traces](MatrixTraceIdentities/TraceResponses.lean).
<!-- matrix-trace-identities:end -->


<!-- grochow-milestones-2124-20261202:start -->
- [Grochow problems 21–24](GrochowMilestones2124/README.md). Polynomial-size expanded sparse refutations for geometric fixed-slice tensor nonisomorphism in characteristic zero and large characteristic, with scoped results on whole-path projections, integral matrix multiplication lifts, and polynomial-cardinal cancellation. Written proofs, exact checks, and two audited Lean lemmas.
<!-- grochow-milestones-2124-20261202:end -->


<!-- invariant-subspace-crossovers-ii:start -->
[Invariant-subspace crossovers, round two](InvariantSubspaceCrossoversII/README.md) proves simultaneous transitivity across inequivalent AF representations, projective-scheme universality for nearby similar nilpotents, exact DVR certificate precision and quadratic three-slice ramification, and sharp square-root tracial moment certification. Written proofs with Lean-checked supporting identities.
<!-- invariant-subspace-crossovers-ii:end -->


<!-- grochow-unfamiliar-crossovers:start -->
[Four Grochow proof crossovers](GrochowUnfamiliarCrossovers/README.md) prove one-square certificates for all real matrix-pencil negatives, a sharp noise threshold for affine polar graphs, exact two-slice matrix-multiplication restrictions in the stated regimes, and exponential collisions of local contraction profiles on closed tensor orbits. Written proofs with supporting Lean checks.
<!-- grochow-unfamiliar-crossovers:end -->


<!-- grochow-milestones-2528-20261202:start -->
- [Grochow problems 25–28](GrochowMilestones2528/README.md). Uniform NC disjoint-support and scoped abstract group decompositions, a deterministic approximation scheme for raw-table semigroup generation, direct biclique counting hardness on connected bipartite hosts, and conductor formulas for characteristic-three cubic systems. Written proofs, exact finite checks, and an audited Lean lemma.
<!-- grochow-milestones-2528-20261202:end -->


<!-- diagonal-conjugacy-certificates:start -->
- [Polynomial certificates for conjugacy against a diagonal matrix](DiagonalConjugacyCertificates/DiagonalConjugacyCertificates.lean). The Lean proofs give a row identity, its factored-polynomial construction and a rational example.
<!-- diagonal-conjugacy-certificates:end -->


<!-- four-outcome-triple-lean:start -->
- [Sharp visibility of three four-outcome measurements in Lean](FourOutcomeTripleCompatibility/Lean/Mathproof/Quantum/FourOutcomeMain.lean). Every triple of four-outcome POVMs on a finite-dimensional complex Hilbert space has generalized compatibility visibility at least $(1+\cos(\pi/9))/3$. The dimension-eight example of Designolle and Farkas attains the bound. The Lean proof includes the degree-three sum-of-squares certificate and uses one native decision for the marginal identity, which also has an [independent arithmetic check](FourOutcomeTripleCompatibility/README.txt). To build the proof with its pinned Mathlib revision, run `lake +leanprover/lean4:v4.33.0 build` from `FourOutcomeTripleCompatibility/Lean`.
<!-- four-outcome-triple-lean:end -->


<!-- tensor-square-transfer:start -->
- [Square tensor transfers and restriction kernels](TensorSquareTransfer/TensorSquareTransfer.lean). Over any ordered field, an equivariant linear restriction kills a vector exactly when the restriction of its tensor-square orbit transfer vanishes.
<!-- tensor-square-transfer:end -->


<!-- addition-chain-transport:start -->
- [Addition-chain transport equations](AdditionChainTransport/AdditionChainTransport.lean). The Lean proofs eliminate acyclic unit equations in any commutative group and reduce the closing relation to an exact power equation.
<!-- addition-chain-transport:end -->


<!-- unique-games-whitehead:start -->
### Unique Games, Whitehead products, and surface localization

A marked sphere extension problem into a fixed $S^2$ preserves every satisfiable constraint subset and the exact minimum violation count of an arbitrary Unique Games instance. The same result holds for a separate fixed finite target whose first Whitehead pairing has order two. For a zero-pairing target, ordinary four-dimensional extension can be polynomial-time while minimum simplex deletion inherits all fixed-factor Min-UnCut hardness. Lean checks the integer subset equivalence and the binary Whitehead gate equations. The topological arguments are written proofs.

The surface reductions preserve minimum section loss for arbitrary permutations and recover unweighted 1-homology localization for finite abelian coefficients. They recover Grochow and Tucker-Foltz's two numbered surface results, originally answered by Borradaile, Maxwell, and Nayyeri. For the related group-action question, the minimum orbit size gives an exact criterion for when an action family inherits all Unique Games gaps.

[Lean statements and full written proofs](UniqueGamesWhitehead/UniqueGamesWhitehead.lean)
<!-- unique-games-whitehead:end -->


<!-- top-simplex-deletion-classification:start -->
### Classifying top-simplex deletion before extension

Fix a finite $(k-1)$-connected target and allow deletion only of the interiors of eligible $d$-simplices through dimension $2k$. For a variable budget the problem is polynomial-time when $\pi_{d-1}$ vanishes and computably enumerable complete when the first Whitehead pairing has a nontorsion value at dimension $2k$. With a nonzero obstruction group, it is NP-complete below dimension $2k$ and at dimension $2k$ when the first Whitehead pairing is rationally zero.

A prime quotient of any nonzero obstruction group yields an exact nearest-codeword reduction. Every fixed approximation factor is NP-hard on feasible instances with positive optimum. The written proofs also classify fixed budgets and give a polynomial-time test for the target invariants at fixed dimension. Lean verifies the exact prime-slack equivalence for every chosen subsystem.

[Mathematical proofs, with a Lean check of the prime-slack subsystem lemma](TopSimplexDeletion/TopSimplexDeletion.lean)
<!-- top-simplex-deletion-classification:end -->


<!-- quadratic-cone-recognition:start -->
- [Quadratic cone rigidity](QuadraticConeRecognition/QuadraticConeRecognition.lean). In a hyperbolic splitting, a quadratic expression vanishing on the singular cone is proportional to the original expression if the residual singular cone spans the residual space, or if the residual form is anisotropic and the field has at least three nonzero elements.
<!-- quadratic-cone-recognition:end -->


<!-- lens-obstruction-meta-theorems:start -->
### Lens theorems for obstruction spectra, exact constraints, and geometry

In dimension $2k$, every boundary-obstruction spectrum is empty or affine exactly when the integral first Whitehead pairing vanishes. Every nonzero pairing admits an exact weighted realization of arbitrary finite constraint systems, through an adjoint ring and one primitive central idempotent. Finite-image pairings also give a parsimonious finite-quotient realization of partition polynomials, including the permanent.

For primary top obstructions, two incident top cells per editable facet allow a polynomial-time graph algorithm. Three suffice for exact nearest-codeword hardness, including nowhere-zero sections of pullbacks of one tangent bundle in every fixed even dimension. The proofs also cover manifold localization and permutation covers, two-dimensional group equations, spatial localization of perturbed zeros, free equivariant maps, and relative homotopies.

Lean checks the Boolean extraction and final relation test. The geometry and complexity proofs appear in the same file.

[Mathematical proofs and Lean certificate](LensMetaTheorems/LensObstructionAlgebra.lean)
<!-- lens-obstruction-meta-theorems:end -->


<!-- rank-two-update:start -->
- [Rank-two updates](RankTwoUpdate/RankTwoUpdate.lean). The Lean theorem characterizes the fixed vectors of a two-covector update that acts by a common scalar on its spanning vectors.
<!-- rank-two-update:end -->


<!-- leading-prime-power:start -->
- [Exact leading power in an integer sum](LeadingPrimePower/LeadingPrimePower.lean). If one summand has an indivisible leading coefficient and all other terms are divisible by the next power, the Lean theorem identifies exactly which power divides the sum.
<!-- leading-prime-power:end -->


<!-- character-descent-finite-galois:start -->
- [Descent of a Galois eigenvector](CharacterDescent/CharacterDescent.lean). A nonzero eigenvector in a finite Galois extension belongs to an intermediate field exactly when its scalar multiplier is trivial on the subgroup fixing that field.
<!-- character-descent-finite-galois:end -->


<!-- lens-homotopy-counting:start -->
### Counting homotopy classes for finite target invariants

For two-dimensional source pairs marked in every component, finite fundamental group $G$ and finite second homotopy group $M$ give a count equal to $|M|^{\chi(X,A)}$ times the count for the semidirect product $M\rtimes G$. This gives polynomial-time counting for abelian semidirect products and #P-completeness under Turing reductions otherwise. For free counting, a cubic Postnikov invariant can give hardness even with trivial action.

The written proofs give sharp higher-dimensional thresholds for square Postnikov invariants, a finite-state algorithm at bounded source treewidth, polynomial algorithms on surfaces and pure two-complexes of edge incidence at most two, hardness at incidence three, and a count-preserving transfer to closed PL manifolds and finite covers. They also give stronger parsimonious and modular classifications for group families. The Lean theorem checks the arithmetic recovering based counts from one free count.

[Lean theorem and written proofs](LensHomotopyCounting/OrbitRecovery.lean)
<!-- lens-homotopy-counting:end -->


<!-- four-point-tensor-signs-and-projective-lines:start -->
### Determinant signs in tensor isomorphism over finite fields

Two written results concern the reverse reduction from special-linear to ordinary tensor isomorphism in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135#S1.SS5). Both results have informal proofs. The unrestricted polynomial-time reduction remains open.

**A four-point formula over the field of three elements.** Write a ternary six-dimensional matrix pencil as an injective linear map $A$ from six label coordinates to six-by-six matrices. Assume it has a nonsingular rational slice and its ordered endomorphisms are scalar: every pair satisfying $D A_i=A_i C$ for all coefficient matrices consists of equal scalar matrices. Suppose the label projection of its rational stabilizer consists of four distinct maps $I,-I,S,-S$, and the two matrix-mode determinant signs agree on every stabilizer element. For any ordinarily equivalent pencil $B$, the product of its two matrix-mode transporter signs is given by a sum of four determinants.

To see this, take a nonsingular slice at $v$ and set $z_i=v_i+t^i$ for $1\le i\le6$, where $t$ has degree greater than 36 over the base field. The six coordinates are linearly independent. The determinant of $X=A(z)$ is nonzero because its defining polynomial has degree at most 36 and nonzero constant term. For an invertible matrix $U$, put $U_j=U^{[3^j]}$, using entrywise powers, and $R_j(U)=U_j^{-1}U_{j+1}$. Let $W$ consist of the labels $w$ over the algebraic closure such that $Y=B(w)$ is invertible and the seven matrices $R_j(Y)$, for $0\le j\le6$, are simultaneously conjugate to the corresponding $R_j(X)$.

Cubing a conjugator gives another conjugator on the overlapping sequence. The overlap has scalar centralizer: its successive products include $X_1^{-1}X_j$ for $1\le j\le6$, and the six corresponding Moore rows span the label coordinates. A matrix commuting with these products therefore gives an ordered endomorphism of the pencil. Normalizing one nonzero conjugator entry to one now makes the conjugator fixed by cubing. Writing it as $C$ with $R_0(Y)=C^{-1}R_0(X)C$, one obtains $Y=DXC$, where $D=YC^{-1}X^{-1}$ is also fixed by cubing. Independence of the $z_i$ forces $D A_i C$ to lie in the coefficient space of $B$ for every $i$. The six images are independent, so this is an ordinary base-field transporter. Conversely, each such transporter yields a point of $W$. The four label actions give four distinct points, all with the same determinant ratio. Since four equals one in the base field, the matrix-mode sign product is

$
\frac{1}{\det A(z)}\sum_{w\in W}\det B(w).
$

When the hypotheses hold in two label modes and the full stabilizer sign image consists of the two simultaneous signs, the corresponding two products decide special-linear equivalence on an ordinary yes pair. Polynomial-time evaluation of the four-point sum from the input tensors remains open.

**A polynomial-time Turing reduction with projective lines in two modes.** Fix a finite field of order $q$. View a tensor as a surjective bilinear map $P\times Q\to R$. Assume each input mode has a spanning collection of geometric projective lines carried onto the corresponding collection by every ordinary isomorphism. The collections and their coordinates in explicit finite extensions must be supplied under this promise or recoverable in polynomial time, with polynomial total description size. Under these hypotheses the entire transporter determinant profile reduces in polynomial time to ordinary tensor isomorphism over the same field. The output mode needs no line collection.

Let $\pi$ be the primes dividing $q-1$. On each line over an extension of degree $e$, mark vector classes modulo the scalar subgroup of order coprime to $q-1$. The number of marks is the $\pi$-part of $q^e-1$, which is $O_q(e)$ by the valuations of $q^e-1$. A specified mark match can be imposed by linked field multiplication tensors: the allowed scalar is a specified representative times a power with exponent equal to that $\pi$-part. Repeated squaring and multiplication impose the power with polynomially many field copies, with the base-field structure and extension coordinates fixed. Ordinary tensor-system block encoding then permits these tests with an ordinary TI oracle. Successively fixing marks finds one feasible permutation between the two inputs and generators for the permutations induced by source automorphisms.

For each feasible permutation choose ambient maps $f_0,g_0$ realizing its tags on the two line collections. For clarity, untagged line-matching equations are linear. Their solution space is an invertible map times the finite reduced algebra of maps diagonal on the spanning lines. This algebra is a product of fields. The distinct kernels of evaluation on lines cut out its distinct field components, so linear algebra gives a matching map nonzero on every component. Correct its scalar on each line to the required $\pi$-part by another linear system. Consistency follows by taking the $\pi$-part of the discrepancy with any feasible witness. Consequently the actual two input maps differ from $f_0,g_0$ by diagonal units of orders coprime to $q-1$.

Let $K$ be the kernel of the linearized source bilinear map, and pull the target kernel back by $f_0\otimes g_0$ to obtain $K'$. In the tensor product of the two diagonal algebras an actual correcting unit $u$ of order coprime to $q-1$ sends $K$ onto $K'$. The linear space of elements sending $K$ into $K'$ is $uC$, where $C$ is the subalgebra preserving $K$. One can find an ambient unit $v$ in this space by linear algebra and support expansion. In detail, for ambient algebra dimension $d$, take $N$ to be the product of $q^i-1$ for $1\le i\le d$. Starting with $v=0$, the element $v^N$ is its support idempotent and belongs to $C$. Until the support is full, add $(1-v^N)b$ for a basis element $b$ that enlarges it. Such an element exists since the space contains $u$. The exponent has polynomial bit length.

The $\pi$-part of $v$ belongs to $C$ because $v=uc$ for a unit $c$ of $C$ and the algebra is commutative. Removing that part leaves a unit that still sends $K$ onto $K'$. Its induced quotient determinant equals that of $u$: their ratio preserves $K$ and has order coprime to $q-1$. This recovers the third determinant as well as the two input determinants. The feasible permutation and stabilizer generators therefore give the full determinant coset.
<!-- four-point-tensor-signs-and-projective-lines:end -->


<!-- four-point-trace-extraction:start -->
### Extracting a four-point Frobenius trace in tensor isomorphism

The following written proofs concern the reverse reduction from special-linear tensor isomorphism to ordinary tensor isomorphism in [Open Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135#S1.SS5). The ground field is $k=\mathbb F_3$. All coordinate changes are independent in the three modes.

**A trace query.** Write $A(u)$ and $B(u)$ for square matrix pencils. A transporter satisfies $B(fu)G=HA(u)$. Put $d_T(u)=\det T(u)$. Then $d_B(fu)=s\,d_A(u)$, where $s=\det H/\det G\in\{1,-1\}$. Suppose the pair is ordinarily isomorphic, $d_A$ is nonzero at some rational label, and $s$ is constant on its transporters. Fix an integer $c$. If the functions $d_A,d_B$ on rational labels have reduced polynomial degree at most $c$, a single ordinary TI query determines $s$ with overhead polynomial in the input size for fixed $c$.

Indeed, give each function its unique representative with every exponent at most two. Its coefficients of degree at most $c$ are recovered from evaluations on vectors with at most $c$ nonzero coordinates. On each coordinate subset of size at most $c$, interpolate on the ternary grid. Setting the other coordinates to zero discards exactly the monomials that use them. This takes polynomial time for fixed $c$. The degree promise ensures that these coefficients give the entire function.

For the label space $U$ use the spaces of polynomial functions of degrees at most $j$, for $0\le j\le c$, with constants, linear functions, inclusions and multiplication by a linear function. Their dimensions are at most $\binom{\dim U+c}{c}$. Tie the linear functions to the dual of the label actor by evaluation. These structures force the induced map on each function space by induction, because products and lower-degree functions span the next space. Mark $d_A$ and $d_B$ as vectors on the two sides. The usual polynomial encoding of linked systems of linear and bilinear maps into ordinary three-tensor isomorphism now asks exactly whether an original transporter satisfies $d_B\circ f=d_A$. An affirmative answer gives $s=1$; on an ordinary yes pair a negative answer gives $s=-1$. The nonzero evaluation keeps the two cases distinct. This construction uses multiplication of polynomial functions in characteristic three and requires no division by a factorial.

For the four-point correspondence, choose $z$ with independent coordinates over $k$ and $A(z)$ invertible. When its four labels are the rational transporter images of $z$ and the sign product is constant, the trace is
$$
\sum_{w}\det B(w)=4s\det A(z)=s\det A(z).
$$
Thus the query returns the trace even when the values at rational labels are used for the oracle and $z$ is over an extension. Every literal six-by-six contraction has degree at most six, so this applies with $c=6$ to the ternary six-dimensional case having those hypotheses. If the full stabilizer sign image is the simultaneous two signs, marking two nonzero contraction determinants in different modes in the same TI query decides special-linear equivalence: the resulting transporters have three equal signs, and the simultaneous negative stabilizer element corrects the negative case. Each of the two trace values can instead be obtained by its own query. The degree condition also covers growing matrix sizes, for example $d_T$ equal to a nonzero scalar times an odd power of a bounded-degree form that is nonzero at a rational point. On ternary points an odd power has the value of the form itself. In unrestricted growing cubes the determinant can have growing reduced degree. The single-multiplier construction itself works over any fixed finite field: use reduced exponents below the field size and try each nonzero scalar multiplier. The simultaneous two-sign correction here uses the ternary hypotheses.

**Bounded-degree factors.** A separate sufficient condition is available when the geometric factorizations of the two formal contraction polynomials are given in finite extensions, the absolute factor degrees are bounded and the total representation size is polynomial. The factors need not span any mode. Normalize one coefficient on each factor to one and group Frobenius conjugates, recording multiplicities and the overall scalar. A transporter permutes the conjugate factors. On matching a factor with its image there is a multiplier $\lambda\in E^\times$, where $E$ is its field of definition. Its contribution to the overall multiplier is $N_{E/k}(\lambda)$ raised to the recorded multiplicity. Over $k$ this norm is exactly the square-class sign of $\lambda$ in $E$.

Track two vector classes on each factor line, modulo square scalars in $E^\times$. A specified signed match is a bounded-degree form comparison linked to the original label map, with the intervening scalar constrained to a prescribed square class. Formal degree-$j$ forms can be presented through the spaces $\mathrm{Sym}^j(U^*)$ and multiplication, with constants and the linear stage fixed as above. For the square constraint use copies of $E$ over $k$, require the auxiliary maps to be $E$-linear, and link the same scalar map on both inputs of field multiplication. The output multiplier is its square; a fixed nonsquare supplies the other class. The extension coordinates can be matched in a common presentation separately at each degree. Trying images of successive marks with ordinary TI queries produces one jointly feasible matching, using polynomially many choices per mark. Multiply the recorded norms with their multiplicities and the target-to-source scalar ratio to obtain $s$. Under the constant-sign hypothesis any feasible matching gives the same answer. This argument assumes the specified factorizations. The first trace query needs no factorization.

**An oracle-free family in growing balanced formats.** For each $n=2k$, where $k\ge3$ is odd, the following $n\times n\times n$ pencils have exactly four rational label maps on an ordinary yes comparison. Their full transporter signs and their four-point trace are computable in deterministic polynomial time from independent raw bases. This is a particular family in each of the dimensions $6,10,14,\ldots$.

Index the $n$ coordinates by two top indices $b_+,b_-$ and leaves $l_{j,\tau}$ for $1\le j<k$, $\tau\in\{+,-\}$. The diagonal of $M(z)$ is $(z_i)_i$. In leaf column $l_{j,\tau}$ the entry at row $b_\tau$ is the sum of all $n-2$ coordinates other than these two endpoints. The entry at row $b_{-\tau}$ is a sum of $j$ distinct coordinates other than its endpoints. Choose these smaller supports in pairs interchanged by the simultaneous swap of $+$ and $-$. All other off-diagonal entries vanish. The all-ones label is nonsingular and the determinant is $\prod_i z_i$.

Here is a raw reconstruction. First recover the unordered determinant factor lines. In the split case choose an extension of power-of-two degree $e\ge n$ with $e<2n$, and $x=(1,\alpha,\ldots,\alpha^{n-1})$ for $\alpha$ of degree $e$. Each rational factor $\ell$ has $\ell(x)\ne0$. The roots of the characteristic polynomial of $M(x)^{-1}M(x^{[3]})$ are exactly the distinct values $\ell(x)^2$, since the determinant pencil factors and $\ell(x^{[3]})=\ell(x)^3$. Either square root gives $\ell(x)$ up to sign. Expansion in the independent coordinates of $x$ gives the rational factor line directly. This calculation survives independent raw matrix bases. Standard fixed-characteristic linear algebra suffices for field arithmetic and splitting: on a squarefree quotient, the algebra fixed by cubing has one ternary coordinate for each irreducible component, and taking gcds against its basis elements minus the three constants separates the components. The splitting field used here can be built by quadratic towers. In the first quadratic field $1+\sqrt{-1}$ is nonsquare by its norm; in succeeding fields adjoining the square root of a nonsquare supplies the next nonsquare by its norm. A generator outside the penultimate field has full degree in this tower.

For each recovered factor $\ell$, solve $M(z)u=\ell(z)v$ as linear identities. Only the two top factors give a nonzero solution. For a leaf factor its row allows only its own leaf coordinate, and an off-diagonal entry outside the two endpoint forms forces that coordinate to vanish. Quotient the input and output spaces by the two top lines on each side. The induced pencil is diagonal, so the same equations recover all the leaf lines in the quotients. Choose paired bases and lift them. The class of each upper-right entry modulo its two endpoint forms is now intrinsic up to scalar: changing lifts adds only a combination of those endpoints. Its support size distinguishes the dense entry from the entry of size $j$. Hence choosing which top goes to which fixes every leaf permutation. There are at most two permutations.

For each permutation, write the pullbacks of the factor coordinates as $a_i z_i$ after reordering. On the complement of a dense edge's endpoints, the vector of target coefficients multiplied by the corresponding $a_i$ must be proportional to the source coefficient vector. All entries on that complement are nonzero. These ratios determine the $a_i$ up to a common scalar: the complements cover every coordinate and meet pairwise since $n\ge6$. The proportionalities are linear equations with one auxiliary scalar per edge. In the ternary field this leaves at most two maps per permutation. For each candidate label map solve $B(fz)G=HA(z)$ by linear algebra and test invertibility.

To justify the last test, an ordered endomorphism preserves the two top lines by the linear identities just used. Its induced maps on the leaf quotients are also diagonal. The two endpoint scalars of each edge must agree because its off-diagonal class is nonzero modulo the endpoint forms. The bipartite graph is connected, making all scalars equal. The remaining off-diagonal endomorphism entries vanish since the endpoint forms are independent. Thus the ordered endomorphisms are scalar, even after field extension. Whenever an invertible solution exists for a fixed label map, its whole solution space is one-dimensional and any nonzero generator is invertible.

In the displayed bases, multiplication of all labels by $-1$ and the simultaneous swap both lift. The swap interchanges $k$ pairs in each mode, giving three negative determinants, while scalar changes contribute only positive determinants since $n$ is even. Consequently there are exactly four label maps and the stabilizer sign image is exactly the two simultaneous signs. The reconstruction transports these conclusions to arbitrary input bases and recovers actual witnesses. In the label mode the four-point trace may therefore be computed directly from the reconstructed maps without an isomorphism oracle.



**Compression by translations.** There is a second reduction for a nonzero determinant function $d$ whose translates span an $r$-dimensional function space $M$. It permits unbounded reduced degree. With an exact polynomial bound given as the value of $r$, preprocessing is Las Vegas polynomial time. With only a polynomial upper bound, it is bounded-error randomized polynomial time. Once the true spaces have been recovered, the sign query is exact.

Choose shifts and evaluation points to find a nonsingular $r$-by-$r$ minor of the matrix with entries $d(x+y)$. Such a minor identifies a basis of translated functions and coordinates for evaluation on that basis. A nonzero function whose translates span a space of dimension at most $r$ has support density at least $1/r$: a basis chosen among its translates must cover the domain by their supports. For any nonzero linear functional on $M$, its values on the translates of $d$ also form a nonzero function with translation rank at most $r$. These two observations show that random shifts and random evaluation points increase each incomplete span with probability at least $1/r$. With known rank, continue until the minor reaches that rank. With an upper bound, polynomial oversampling makes the probability of missing either span arbitrarily small. Additional evaluations on the selected rows give the matrices of translation by each coordinate vector.

Write $N_v$ for translation by $v$ minus the identity. Start with constants $M_0$ and set $M_j=\{a\in M:N_{e_i}a\in M_{j-1}\text{ for every coordinate }i\}$. The filtration exhausts $M$, since differences lower reduced polynomial degree. Its nonzero bottom space contains the constant one. Set $M_{-1}=0$. On successive quotients the maps
$
U\times (M_j/M_{j-1})\longrightarrow M_{j-1}/M_{j-2},\qquad (v,[a])\longmapsto [N_v a]
$
are bilinear and separate elements in their second argument. Indeed, the cross term in $N_{v+w}=N_v+N_w+N_vN_w$ lowers the filtration by two, and separation is the defining condition of $M_{j-1}$. Pin the constant one and the highest nonzero symbol of $d$. Link the derivative maps to the original label actor. Induction from the constants shows that an auxiliary transporter, if it exists, is uniquely determined by that actor on each graded quotient. The natural pullback takes the highest symbol to the same sign multiple as $d$, so the decorated ordinary TI test reads the sign. All auxiliary dimensions are at most $r$. For example, dependence on at most logarithmically many unknown linear coordinates gives polynomial translation rank, since every shift acts through those coordinates. The number of labels in a Frobenius fiber gives no such rank bound in this proof.

When $r$ is odd there is an oracle-free readout after this preprocessing. On the formal vector space with basis $[x]$ for rational labels, take the symmetric form $B_d([x],[y])=d(x+y)$. Its rank is $r$. A label change realizing the sign $s$ takes the form to its $s$-multiple, so the discriminant of its nondegenerate quotient changes by $s^r=s$ in ternary square classes. The row indices of a nonsingular Hankel minor give a basis of that quotient. The Gram matrix on those same indices in both slots computes the discriminant using only $r^2$ determinant evaluations. For an even function, inversion $[x]\mapsto[-x]$ also gives two intrinsic nondegenerate orthogonal summands of the quotient. Either summand of odd dimension suffices by the same argument. In contrast, the balanced family with $d(z)=\prod_i z_i$ has translation rank $2^n$, since on each coordinate the translates span $1,z_i$ and the products of these basis functions are independent. It has exactly four label maps despite this exponential rank.

**An oracle-free sign with an irreducible factor of growing degree.** Suppose the raw determinant function becomes $h(t,z)=t^2Q(z)$ in some linear coordinates, with $Q$ nondegenerate of odd rank $m\ge3$ on the $m$ coordinates $z$. Its sign between ordinarily isomorphic pencils is deterministically recoverable without a TI query. Reconstruct $h$ as a degree-four function. In degree at most two, its pointwise annihilator is precisely the line spanned by $1-t^2$. To see this, diagonalize $Q$. A quadratic polynomial vanishing wherever $Q\ne0$ vanishes at both signs of every coordinate unit vector. Its linear coefficients are zero and all diagonal coefficients equal minus its constant. Two basis vectors with equal diagonal sign exist since $m\ge3$. Testing both signs on that pair kills the constant and the crossing coefficient. For a pair of opposite signs, add any third basis vector. All eight sign choices have nonzero $Q$ and their distinct pair characters isolate the crossing coefficient. Thus the polynomial is zero. Applying this argument at $t=1$ and $t=-1$ proves the annihilator assertion.

Compute the annihilator by linear equations in degree at most six and normalize its generator to constant one. This recovers $t^2$ and the hyperplane $\ker t$. The quadratic part of $h$ on either other coset gives a nondegenerate form on that hyperplane, independent of the choice of origin there. Compare the determinant square classes of these forms. A ternary sign multiple changes the discriminant by exactly that sign because $m$ is odd.

For a realization, take $s=3^a$, $a\ge1$, and build a matrix of size $ms+1$. Its central diagonal entry is zero. The remaining $m$ blocks are size-$s$ chains, with diagonal $t$ and superdiagonal $-z_i$ in chain $i$. The central row meets the first position and the central column meets the last position of chain $i$, both with entry $z_i$. Taking the Schur complement over the rational function field gives the formal determinant
$
-t^{(m-1)s}\sum_{i=1}^{m} z_i^{s+1}.
$
The last factor is absolutely irreducible: its gradient has no projective zero, whereas two hypersurface components in projective dimension at least two would intersect. On ternary points the determinant is $-t^2\sum_i z_i^2$. Both the number of labels and the irreducible factor degree can grow. This construction establishes a paired determinant readout; no four-element label-stabilizer hypothesis is asserted for these examples.

These are informal mathematical proofs. The growing balanced family and the bounded-degree conditions give uniform algorithms on their stated domains. A uniform polynomial-time extraction or ordinary-TI reduction for arbitrary growing pencils with four transporter labels remains open, as does the general reverse reduction.
<!-- four-point-trace-extraction:end -->


<!-- tensor-action-cryptography-notes:start -->
### Tensor-action cryptography and mutually unbiased measurements

[Four informal proof notes](TensorActionCryptoNotes/README.md) cover a plaintext invariant of public orthogonal chaining, exact GL–SL one-pair distribution transfers and a two-sample bilinear invariant, affine parabolic transporter fibers, and the measurement quantities fixed by mutual unbiasedness.
<!-- tensor-action-cryptography-notes:end -->


<!-- tensor-determinant-characters-regular-pencils:start -->
### Reading determinant characters of tensor isomorphisms

These are informal proofs about special-linear tensor isomorphism. A transporter of bilinear maps $A,B:U\times V\to W$ is a triple satisfying $B(Fu,Gv)=H A(u,v)$. Ordinary TI allows invertible $F,G,H$. Special-linear TI requires all three determinants to be one. The results below include a complete decision criterion for one singular family over every field, a criterion for reading signs from adjoint algebras over $\mathbb F_3$, and a reduction valid for arbitrary ternary tensors. The last result still has an orientation constraint in its target.

#### A singular family with an exact answer over any field

Put $n\geq 3$, $m=n-1$. A star pencil has $m$ independent slices spanning $e\wedge k^n\subseteq \bigwedge^2 k^n$ for some nonzero $e$, in independent row and column coordinates. We identify a bivector $x\wedge y$ with the alternating matrix $xy^t-yx^t$, also in characteristic two. Every nonzero slice has rank two. Ordinary equivalence and a transporter to the standard model can be found by linear algebra in the input coordinates.

Indeed, for a square matrix space $S$ solve the linear equations
$$
\mathcal J(S)=\{J: MJ\text{ is alternating for every }M\in S\}.
$$
Here alternating includes zero diagonal in characteristic two. If $S'=PSQ^{-1}$, then $\mathcal J(S')=Q\mathcal J(S)P^t$. In the standard star, for the matrix supported on an edge $ij$, the diagonal equations give $J_{ij}=J_{ji}=0$. The off-diagonal equations force the two rows $i,j$ to vanish off those diagonal positions and give $J_{ii}=J_{jj}$. The star edges cover and connect the vertices. Hence $\mathcal J(S)=kI$.

Test that the slices are independent and that $\mathcal J(S)$ is a line generated by an invertible $J$. In the alternating space $SJ$ find the common solutions of $v\wedge \omega=0$ for all $\omega\in SJ$. For a nonzero $v$, the kernel of wedging by $v$ on bivectors is exactly $v\wedge k^n$, as is seen by completing $v$ to a basis. Thus a nonzero solution and $\dim SJ=n-1$ identify a star. Its common solution space is exactly $kv$, since $\dim k^n/kv\geq 2$. A basis beginning with $v$ identifies the alternating space with the standard star. Multiplication by $J$ and the change of basis on the slices give the independent column and label maps. This proves recognition and constructs an ordinary transporter when both inputs are stars of the same size.

Use the convention $B(Fz)=P A(z)Q^{-1}$. From any ordinary transporter between two stars put $p=\det P$, $q=\det Q$, and $f=\det F$. Then the exact criterion is
$$
\boxed{\quad A\simeq_{\rm SL}B\quad\Longleftrightarrow\quad
q^{\,n-1} f^{\,n}/p\ \in (k^\times)^{\,n(n-2)}.\quad}
$$
To prove it, work in the standard star. Every automorphism satisfies $QP^t=tI$ by the symmetrizer line. Thus $F$ acts on the bivectors as $t^{-1}\bigwedge^2P$. The common wedge kernel forces $Pe=ae$. Write $d$ for the determinant of $P$ on the quotient by $ke$. Conversely any such $P$ and any $t\ne 0$ induce an automorphism, with
$$
(p,q,f)=(ad,\ t^n/(ad),\ t^{-(n-1)}a^{n-1}d).
$$
All $a,d,t\in k^\times$ occur. With $x=pq$, $y=f/p$, the residual equations are $x=t^n$ and $y=t^{-(n-1)}a^{n-2}$. Therefore $x^{n-1}y^n=a^{n(n-2)}$. Conversely, given such an $a$, write $z=y/a^{n-2}$ and set $t=xz$. Then $x^{n-1}z^n=1$ gives both $t^n=x$ and $t^{-(n-1)}=z$. Take $d=p/a$. This identifies the determinant image of the stabilizer exactly. The determinant triples for a pair form a translate of that image, which proves the criterion.

Over a finite field of order $Q_0$, test a nonzero value $h$ for membership by $h^{(Q_0-1)/\gcd(Q_0-1,n(n-2))}=1$. Recognition and the full decision take polynomially many field operations and exponentiation steps, without a TI oracle. Over $\mathbb F_3$ the odd-dimensional stars have one SL orbit inside their ordinary orbit. In even dimension there are exactly two, distinguished by $pq$. More generally, for *any* even-dimensional ternary square space with invertible symmetrizer line, every ordinary transporter has the same $pq=\det J_B/\det J_A$. Generator rescaling disappears since $n$ is even. The star calculation proves when this bit suffices for all three orientations.

#### Adjoint algebras that expose transporter signs

For a pair of tensor modes put its slices into a matrix space $S$ with row space $X$ and column domain $Y$. Use the pointwise adjoint algebra
$$
D=\{(a,b)\in\operatorname{End}(X)\times\operatorname{End}(Y):aM=Mb\ \text{for every slice }M\}.
$$
The products are componentwise, and the units act as tensor automorphisms fixing the third mode. Use additive sign bits in $\mathbb F_2$ over $k=\mathbb F_3$. Transposing or dualizing a mode leaves its sign bit unchanged.

Write $J$ for the radical of $D$, and write $D/J=\prod_i M_{d_i}(E_i)$ with finite field centers $E_i$. On the layers $J^r X/J^{r+1}X$ take the total multiplicity $m_{Xi}$ of the natural simple module $E_i^{d_i}$, summed over the layers. Define $m_{Yi}$ in the same way. The unit group has sign image
$$
L=\operatorname{span}_{\mathbb F_2}\{(m_{Xi},m_{Yi})\bmod 2\}_i.
$$
On a simple module the determinant of a matrix unit-group element $C_i$ as a $k$-map is $N_{E_i/k}(\det_{E_i} C_i)$. These norms give either sign independently in the factors. Units lift across a nilpotent ideal and the kernel acts unipotently. Multiplication of determinants across the layers proves the equality.

Suppose now that each matrix size $d_i$ is even. Choose, independently for each input, matrix-algebra coordinates on the quotient, bases of the layers as direct sums of natural modules, and lifts to bases of $X,Y$. Use one coordinate model for each finite field degree in these choices. For an ordinarily isomorphic pair, the *exact* projected row and column sign coset for all transporters is the pair of source-to-target basis determinant ratios, modulo $L$. In particular this reads any pair character annihilating $L$.

For the proof, a transporter induces the same isomorphism of adjoint algebras on the row and column representations. On the simple quotients it permutes factors and acts locally by a field automorphism followed by conjugation by a matrix $C_i$. Indeed its action on the center gives the field map, and a center-linear change of matrix units is conjugation by the change of basis of the natural module. On a block containing $m$ copies of a simple, the residual intertwiner after this change acts on the multiplicity space by a matrix $B$. Its determinant contribution is $N(\det B)^{d_i}=1$. The field automorphism, acting once on each of $d_i m$ coordinates, also has sign $+1$. Factor permutations reorder blocks of even dimension. The remaining signs are precisely the contributions of the $C_i$, with the same $C_i$ on the two modules and on all layers. They give a vector of $L$. Composing the transporter with units realizes every vector in that translate and keeps the third mode fixed.

Two mode pairs satisfying this hypothesis suffice to decide full SL equivalence after one ordinary TI decision. For pairs $12$ and $23$, test whether the coset on $12$ contains $(0,0)$ and whether the projection of the $23$ coset on coordinate $3$ contains zero. If both tests pass, start with a transporter of third sign zero. Its first two signs belong to $L_{12}$, so a pointwise unit corrects both while preserving the third. This last step establishes simultaneous correction, including possible correlations among the three signs.

The sign tests are polynomial with the quotient and layer coordinates given. They are also polynomial directly from the tensors when the two adjoint algebra dimensions are bounded by a fixed constant. Solve for the adjoint by linear equations. In bounded dimension over a fixed finite field, one can enumerate ideals, matrix-algebra charts of the semisimple quotient, and field coordinates at constant cost. In each layer use the first diagonal matrix unit in each factor, choose a basis of its image over the center by linear independence, and apply the other matrix units to obtain the full basis. All operations involving the growing mode spaces are polynomial. The even-size hypothesis does not bound the dimensions of the original modes. For example, an identity pairing of dimension two shared by two modes gives a unital copy of $M_2(k)$ in their pointwise adjoint algebra. This forces each $d_i$ to be even, since the natural module of a quotient factor restricts over its center to a sum of two-dimensional modules for $M_2(E_i)$.

#### A regular pencil normal form for arbitrary ternary tensors

For arbitrary positive mode dimensions over $\mathbb F_3$, at most seven queries suffice to the following signed problem. Given a fixed semisimple matrix $\Gamma$ and two matrix spaces, does a determinant-one matrix commuting with $\Gamma$ conjugate the first space to the second? The constructed spaces contain invertible matrices. In each space the singular locus is one linear hyperplane, and the product of any two members of that hyperplane is zero. The construction has polynomial size. The target still asks for a determinant-one conjugator.

Fix a nonzero character $\epsilon\in\mathbb F_2^3$ and put $V_0=k$. For $1\leq i\leq 3$ take $c_i$ from $\{2i+1,2i+2\}$ with parity $\epsilon_i$. Choose $c_0$ from $\{1,2\}$ so that $N=\sum_{i=0}^3 c_i\dim V_i$ is even. Put $E_i=\mathbb F_{3^{c_i}}$ and $Z=\bigoplus_{i=0}^3 E_i\otimes_k V_i$. On each block let $\Gamma$ multiply the coefficient field by a generator of that field over $k$. The four minimal polynomials have distinct degrees. Let $Q$ be the Frobenius $x\mapsto x^3$ on each coefficient field, tensored with the identity on $V_i$.

View $A(v)$ as a map $V_2\to V_3$ for $v\in V_1$. Choose nonzero fixed $k$-linear maps $K_{10}:E_0\to E_1$ and $K_{32}:E_2\to E_3$. Make $R_A$ the space parametrized by $v$, whose only nonzero blocks are $K_{10}\otimes(1\mapsto v)$ from block $0$ to $1$ and $K_{32}\otimes A(v)$ from $2$ to $3$. Set $S_A=kQ+R_A$. The two off-diagonal positions cannot compose. Every element with nonzero $Q$ coefficient is block triangular with invertible diagonal. Hence $R_A$ is intrinsically the singular hyperplane of $S_A$.

If $D$ centralizes $\Gamma$, it is block diagonal and $E_i$-linear on block $i$. If $DS_A D^{-1}=S_B$, then $DQD^{-1}$ is block diagonal and equals $\lambda Q$, with $\lambda\in k^\times$. At least one occupied block has odd $c_i$. Taking the $c_i$th power there gives $\lambda=1$. Commutation with coefficient Frobenius now forces every block of $D$ to have entries in $k$ in an $E_i$-basis induced by a $k$-basis of $V_i$. Thus $D_i=1\otimes g_i$. Write $g_0=s$. Conjugation on the two off-diagonal blocks gives precisely
$$
B(g_1v/s)=g_3 A(v)g_2^{-1}.
$$
Consequently $(g_1/s,g_2/s,g_3/s)$ is an original transporter, and every original transporter occurs with $s=1$. The determinant of $D$ equals the character $\prod_{i=1}^3 \det(g_i/s)^{\epsilon_i}$ because $s^N=1$. This proves the claim for the chosen character. If a mode has dimension zero, both tensors in a common format are already zero and the identity suffices.

Finally, the sign triples of an ordinary transporter set form an affine subspace of $\mathbb F_2^3$ whenever the set is nonempty. An affine subspace missing the origin has a linear character constantly equal to one on it, by separation in the quotient by its direction space. Thus all seven signed queries answer yes exactly when a single transporter satisfies all three determinant conditions. This works for arbitrary input tensors, including those whose original slices are all singular. Extracting the remaining conjugator sign by ordinary TI on these pencils is unresolved. In particular $\det(DXD^{-1})=\det X$ carries no such sign.

#### Extension of the normal form to every fixed finite field

The preceding signed conjugacy target also suffices for literal determinant-one equivalence over each fixed finite field $k=\mathbb F_q$. For $q=2$ all invertible determinants are already one. For $q>2$ put $h=q-1$. Use the characters $\prod_i (\det g_i)^{e_i}$ for $(e_1,e_2,e_3)\in(\mathbb Z/h)^3$ other than zero. For a nonempty transporter coset missing the identity triple, some character is identically different from one on the coset. Indeed the quotient of $(k^\times)^3$ by the stabilizer determinant image is a finite abelian group of exponent dividing $h$. For a nonzero coset representative, project onto a cyclic direct factor where it is nonzero and embed that factor in $k^\times$. The resulting character on the original group has the displayed form.

Choose four distinct degrees $c_i>1$ in disjoint intervals of length $h$, taking $c_i\equiv e_i\bmod h$ for $i=1,2,3$ and $c_0\equiv-\sum_{i=1}^3 c_i\dim V_i\bmod h$. This ensures $s^N=1$ for every scalar $s\in k^\times$. Keep the semisimple marker and the graph blocks. Replace the diagonal block of $Q$ on each coefficient field $E=\mathbb F_{q^{c_i}}$ by $\Phi+bI$, where $\Phi(x)=x^q$ and $b\in E^\times$ is chosen with $N_{E/k}(-b)\ne 1$. Such a choice exists by surjectivity of the finite-field norm and $q>2$. A nonzero kernel vector would give $x^{q-1}=-b$ and hence $N(-b)=1$. Thus every diagonal block is invertible, as the pencil construction requires.

If an $E$-linear $D_i$ conjugates this block to $\lambda(\Phi+bI)$, its equation says that the $\Phi$-semilinear operator $D_i\Phi D_i^{-1}-\lambda\Phi$ equals the $E$-linear operator $(\lambda-1)b I$. An operator of both types vanishes, since some $a\in E$ has $a^q\ne a$. Hence $\lambda=1$ and $D_i$ has entries in $k$. This avoids any restriction on the orders of the tested characters. The graph-block proof now gives $\det D=\prod_i\det(g_i/s)^{e_i}$ exactly. At most $(q-1)^3-1$ oriented conjugacy queries on the same type of regular pencils suffice, with polynomial overhead for fixed $q$. This count is not a bound polynomial in $\log q$ when the field varies. The unrestricted ordinary-TI reduction remains unresolved even for $q=3$.

These results have written mathematical proofs only. No formal verification or claim of novelty is made.
<!-- tensor-determinant-characters-regular-pencils:end -->


<!-- github-lean-proof-crossovers:start -->
### Crossovers with published Lean proofs

- [Exact cap sizes on rank-one tensor cones](GitHubProofCrossovers/Algebra.md). A field-multiplication map attains the ruling bound on the entire affine and projective Segre variety. The proof includes exact variants for bounded occupancy on a line and for prescribing the origin. The same note gives a Lean-checked multiplicity bound for high-degree vertices in majority levels of cubic bent functions.
- [Boundary-preserving cochain repair](GitHubProofCrossovers/Relative.md). Bounded-degree coboundary expansion gives uniform repair with fixed values on a positive fraction of disjoint marked top faces. Lean checks the additive repair step.
- [Planar distances in bent Cayley graphs](GitHubProofCrossovers/Geometry.md). After keeping any positive fraction of vertices and changing fewer than half the retained adjacencies per vertex, almost every pin still determines \(N^{1-o(1)}\) incident lengths in every injective planar placement.
- [Graph invariant profiles and spectral canonization](GitHubProofCrossovers/Graph.md). Cycles and thetas determine low-degree invariant profiles on regular high-girth graphs. On promised Cartesian products of cycles the adjacency spectrum determines a canonical labeled graph, and the first differing factor length is the exact invariant-separation degree.

The notes state the scope of each proof and distinguish written arguments from the audited Lean components.
<!-- github-lean-proof-crossovers:end -->


<!-- cup-polynomial-lifting:start -->
- [Sharp dimension cutoff for relative lifting with a cup-polynomial invariant](CupPolynomialLifting/CupPolynomialLifting.lean). For a single even integral first-stage generator, torsion nonlinear coefficients give decidability in all dimensions of the two-stage target. An infinite-order nonlinear coefficient gives computable-enumerability completeness at the obstruction degree, even with a fixed marking. The file contains the written topological proof and a Lean proof of the finite residue test.
<!-- cup-polynomial-lifting:end -->


<!-- fixed-map-threshold:start -->
- [The first undecidable dimension of relative lifting through a fixed map](FixedMapThreshold/FixedMapThreshold.lean). For finite simply connected total space and base with simply connected homotopy fibre, the first rational Moore-Postnikov stage without a fibrewise Mal'cev operation determines the exact undecidability threshold. The file includes the written classification and a Lean proof of the cancellation calculation.
<!-- fixed-map-threshold:end -->


<!-- lifting-complexity-cutoff:start -->
- [The complexity classification of relative lifting through a fixed map](LiftingComplexityCutoff/LiftingComplexityCutoff.lean). The integral and rational fibrewise Mal'cev conditions give the polynomial-time, NP-complete and halting-complete ranges for fixed maps of finite simply connected complexes with simply connected homotopy fibre. The file includes the written proofs, a separate finite-stage constraint satisfaction argument and two Lean lemmas for the cyclic operation.
<!-- lifting-complexity-cutoff:end -->


<!-- lifting-counting-cutoff:start -->
- [The exact counting cutoff for relative homotopy lifts](LiftingCountingCutoff/LiftingCountingCutoff.lean). For a fixed map with finite fibre homotopy groups through the source dimension, the truncated fibrewise free-loop fibration determines the polynomial-time versus counting-complete boundary. The file includes the written proof, twisted cup-polynomial examples, and a Lean proof of the equal-cardinality identity.
<!-- lifting-counting-cutoff:end -->


<!-- odd-closed-walk-spectrum:start -->
### Odd girth and complexity of graph homomorphism queries

Fix the digraph $T$ consisting of a directed 2-cycle and a disjoint directed cycle of odd prime length $p_e$ for each machine $e$ that halts on blank input. Here $p_e$ is the $e$-th odd prime. Given an explicit finite digraph $G$, ask whether it maps into the disjoint union of $T$ with the bidirected version of a fixed finite undirected graph $H$. The shortest odd cycle length $g$ of $H$ gives three outcomes. A loop gives constant yes. Finite odd girth at least 3 gives NP-completeness. Bipartiteness gives computably enumerable completeness under computable many-one reductions. A computable presentation of the target uses distinct candidate cycles indexed by machine and exact halting time, with decidable adjacency.

An odd directed cycle of length $m$ maps into the bidirected control exactly when $m$ is at least its odd girth. An odd closed walk contains an odd cycle, and a shortest odd cycle admits all longer odd walks by two-step returns. Thus at finite girth only the finitely many selected primes below $g$ remain as separate components, giving NP membership. On symmetric inputs the classical [Hell–Nešetřil graph coloring theorem](https://doi.org/10.1016/0095-8956$90$90132-J) supplies NP-hardness. In the bipartite case the directed cycle of length $p_e$ tests precisely whether machine $e$ halts, since maps of directed cycles correspond to divisibility. Conversely, enumeration of all finite vertex assignments semidecides the query.

If the selected prime set varies while $H$ stays fixed, the least prime $p<g$ on which two selections differ is exactly the least size of a distinguishing input. The directed $p$-cycle attains it. In any smaller connected input, signed spanning-tree heights give cycle discrepancies of absolute value at most the vertex count. A map into a differing prime cycle forces all discrepancies to be multiples of its length. They cannot all vanish since this would give a map to the common 2-cycle. The same argument applied to a weak component handles disconnected inputs. On a nonempty computably enumerable family of loopless nonbipartite controls, the uniform promise problem is NP-complete for bounded odd girth and computably enumerable complete for unbounded odd girth. A bound gives one finite exception table for the whole family. Without a bound one can choose a control whose odd girth exceeds any specified prime.

[Lean proof of the odd closed-walk spectrum](OddWalkSpectrum/OddWalkSpectrum.lean). The complexity classifications and distinguishing-size formula have written proofs. Lean verifies the odd-length tail lemma for arbitrary symmetric relations. General complexity universality for infinite templates and prime-cycle divisibility have prior constructions in [Bodirsky and Grohe](https://www.lix.polytechnique.fr/page/index.php?path=publications%2Fnodich.pdf&username=bodirsky) and [the homomorphism order of directed cycles](https://iti.mff.cuni.cz/series/2017/664.pdf).
<!-- odd-closed-walk-spectrum:end -->


<!-- lifting-approximation-cutoff:start -->
- [Approximation thresholds for relative homotopy lift counts](LiftingApproximationCutoff/LiftingApproximationCutoff.lean). The written proofs give an approximation-preserving constraint equivalence, sharp classifications for cup-polynomial maps and the first Whitehead dimension, and Ising examples with three approximation behaviours. Lean verifies the Boolean gate score.
<!-- lifting-approximation-cutoff:end -->


<!-- manin-observation-spectrum:start -->
- [Exact distinguishing dimensions for marked extensions](ManinObservationSpectrum/ManinObservationSpectrum.lean). A single finite simply connected target realizes any finite set of first distinguishing dimensions above a shared NP threshold, with selectable undecidability thresholds. The written proofs also give independent extension tests on one marked sphere and first distinguishing dimensions for finite relative homotopy counts. Lean verifies the abstract first-distinction and truncation lemmas.
<!-- manin-observation-spectrum:end -->


<!-- grochow-observation-geometry:start -->
### When tensor observations recover isomorphism

[Lean proof of the low-rank probe bound and homogeneous Boolean identities](GrochowObservationTransfer/GrochowObservationTransfer.lean). The results below have written complexity proofs. Lean checks the symmetric-matrix pushforward rank bound and two identities used in the counting construction.

<details>
<summary>Local graph models, isomorphism precision, and search-to-decision</summary>

**Local graph models.** For a tensor slice space $S$, the primitive central idempotents of its adjoint algebra $E=\{(a,b):aM=Mb\text{ for all }M\in S\}$ give intrinsic matched row and column blocks. If the maximum block matrix dimension is logarithmic in input size and the dual constraint space is spanned by constraints supported on at most a fixed number of blocks, tensor isomorphism reduces to graph isomorphism. Enumerate the small block vector spaces, their operations and evaluations, and the bounded-support dual constraints as a finite relational structure. Its isomorphisms implement local changes of basis and preserve the spans of the listed constraints, hence preserve $S$. The same construction handles congruence by including the row-column dual pairing. Cut codes of graphs with added universal vertices supply GI-hard instances by their triangle-generated duals and Whitney's theorem. A complementary TI-hard construction uses just one intrinsic block. Extend a symmetric multiplication map on $V$ by zero to a larger vector space $U$, add a distinguished direction $a$ and set $au=u$ in a fresh output copy of $U$. The old space $U$ is exactly the directions whose multiplication rank is below $\dim U$. The new star slices force the adjoint algebra to consist of scalars plus a square-zero ideal. One can therefore recover the input multiplication map while forcing a single block. [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [graphical matrix spaces](https://arxiv.org/abs/2206.04815).

**Precision.** For a finite commutative cube-zero algebra over $\mathbb F_3$, each compatible map of generator spaces lifts to $3^{uv}$ algebra maps, where $u$ counts source generators and $v$ is the target annihilator dimension. Compare multiplication quotients of $\operatorname{Sym}^2\mathbb F_3^n$ by full-rank relation lines of opposite discriminant, with even $n$. Any probe distinguishing them needs at least $n$ generators, since a pushed-forward relation has rank at most the number of probe generators. Consequently all probes agree modulo $3^{nv}$, with $nv=\Omega(d^{3/2})$ in total dimension $d$. At $n$ generators the difference is measured by the order of the relevant line stabilizer. For nested relation spaces, the least rank in the difference equals the least number of generators of any exact distinguishing probe. The affine matrix rank bound gives a matching $O(d^{3/2})$ precision upper bound on that domain. For graphs, recovering injective counts by partition subtraction gives a linear precision bound at a fixed prime. Two disjoint cycles of length $2m$ and one cycle of length $4m$, with each vertex replaced by $p$ twins and $p$ odd and coprime to $m$, attain linear order. [Affine rank theorem](https://arxiv.org/abs/1102.4027) and [homomorphism reconstruction](https://arxiv.org/abs/2105.03274).

**Fixed target and modulus.** For the two-dimensional algebra with $a^2=z$ and other basis products zero, a count from $u$ source generators is $3^u(1+2N)$, with $N$ the number of projective solutions of homogeneous quadratic multiplication constraints. One can encode any Boolean circuit's accepting inputs into those projective solutions by imposing $x^2=tx$ on every wire, homogenizing the gate equations with $t$, and requiring the output wire to equal $t$ in the nonzero chart. The zero chart contains only zero. Modulo a fixed $M=3^b m$ with $3\nmid m$, the characteristic part is easy by enumerating only the inputs with fewer than $b$ generators. The other part is polynomial-time equivalent to counting satisfying assignments modulo $m/\gcd(m,2)$. The exact problem is $\#\mathrm P$-complete.

**Transporters.** A polynomially enumerable covariant spanning set in one tensor factor suffices for search, exact counting and special-linear decision using a TI decision oracle. Marked images are enforced by a shared scalar anchor and a diagonal marker block. A path of overlapping neighborhoods with one end distinguished forces each marker coordinate line to remain fixed. Use constant-part tensor gadgets, then peel the stabilizer chain by ranging over the spanning set. For SL, use determinants of the resulting stabilizer lifts and the unit kernel. The latter determinants are obtained by taking norms on the simple factors of its semisimple quotient, with the natural module multiplicities as exponents. For hidden graphical tensors the degree differences on the two sides generate the available determinant correction when the other two determinants are fixed. If their gcd with $q-1$ is one, every ordinary transporter can be corrected to an SL transporter, and hidden graphical recognition and graph isomorphism give a many-one branch of Open Question 1.9. [Classical-group question](https://arxiv.org/abs/2306.03135) and [linear-length gadgets](https://arxiv.org/abs/2306.16317).

**Cayley tables beyond class two.** For exponent-$p$ groups of class below $p$, pass to their Lazard Lie brackets. In a marked tensor query link the three original actions as for a multiplication tensor, link the reference singleton actions the same way, and include its product with itself. This forces the reference scalar to be one while preserving the linked Lie actions. The constant-part reductions give length $O(n)$ for $n=\log_p |G|$, so the resulting class-two Baer query tables have polynomial size. Enumerate the original Lie vectors for candidate basis images, using the marked queries to find a transporter and count all transporters by stabilizer orbits. This extends the class-two search and counting scope of [Grochow and Qiao IV](https://arxiv.org/abs/2306.16317).

</details>
<!-- grochow-observation-geometry:end -->


<!-- observation-precision-crossovers:start -->
- [Observation precision in algebras, topology, and graphs](ObservationPrecisionCrossovers/ObservationCrossover.lean). Quadratic modular precision is necessary and sufficient up to constants for reconstructing two-step algebras. Normalized modular comparison is polynomial-time at bounded product-space dimension. Relative homotopy counts in dimension three recover tensor-isomorphism-complete algebra data. Further theorems classify modular lift counts and realize arbitrary finitely supported graph prime-power thresholds. Lean checks the polynomial and arithmetic identities used in the reconstructions.
<!-- observation-precision-crossovers:end -->


<!-- grochow-probe-degrees:start -->
### Precision, parity, and transporter recovery

[Lean lemmas on polynomial specialization and cyclic-vector rigidity](GrochowProbeDegrees/GrochowProbeDegrees.lean). The complexity results below have written proofs. Lean verifies the underlying minimal-polynomial vanishing test and the uniqueness of a commuting linear map fixing a cyclic vector.

<details>
<summary>Group precision, graphical SL isomorphism, and quadratic or prime-power transporters</summary>

**Group homomorphism counts.** For targets of order at most $p^d$, the precision needed for equality of all finite $p$-group homomorphism counts to imply isomorphism is exactly $d$ for abelian targets, and of quadratic order for class-two groups of exponent $p$ at any fixed odd prime. Cyclic probes recover abelian invariant factors. For an upper bound in general, subtract proper quotient counts to recover injective counts, then use the self-count of the larger target, whose automorphism order has $p$-valuation at most $\binom d2$. For a lower bound use $K=\mathbb F_{p^n}$ and a bracket on $K^2$ defined by $\bigl(\operatorname{Tr}(xy'-x'y),\operatorname{Tr}(\theta(xy'-x'y))\bigr)$, with an annihilator of dimension $v$. Choose two degree-$n$ parameters whose Frobenius orbits are not projectively equivalent, which distinguishes the bracket pencils. A probe factors through its class-two exponent-$p$ quotient. For $u$ generators, Fourier expansion in the bracket relations gives terms of the form $p^{n(2u-\operatorname{rank}(C+\theta D))}$ with alternating relation matrices. When $u<2n$, every principal Pfaffian has degree below $n$, so all terms agree for the two targets. At larger $u$ the central lift factor is divisible by $p^{2nv}$. A block pencil realizing the minimal polynomial at $u=2n$ gives a strict difference. [Genus-two bracket geometry](https://arxiv.org/abs/1508.03033) and [homomorphism reconstruction](https://arxiv.org/abs/2105.03274).

**Graphical tensors.** Intrinsic idealizers recover the bipartite support. Let $g$ be the gcd of $q-1$ and all degree differences within each side. After coordinate normalization a residual determinant coset is computed in $\mathbb F_q^\times/(\mathbb F_q^\times)^g$. Idealizer units remove every other multiplicative degree of freedom. An incidence transporter contributes the product of its cell sign and its two side signs raised to the representative degrees. If the image of $-1$ is trivial, the stratum is equivalent to GI. If it survives, the stratum is equivalent to the existence of an even isomorphism between labeled graphs. Lower reductions use oriented incidence fibers of a clique containing the input vertices, degree-two vertices for encoded edges, and even cycles that distinguish auxiliary vertices without changing the sign. The binary ordered-pair parity quotient compiles the remaining sign test into binary TI. This classifies the graphical branch of [Open Question 1.9](https://arxiv.org/abs/2306.03135).

**Matrix conjugacy.** A bounded radical of the trace form restricted to a matrix space, together with logarithmic intrinsic block side length, gives a many-one GI reduction. Repair the trace form by marking rank-one linear tests that separate its radical, then encode the canonical projector by pairings with local rank-one probes. This permits dual constraints of unbounded support. Thick blocks constrained by a code on their traces give GI-hard examples even with radical zero. Another polynomial branch for associative matrix subalgebras uses bounded Jacobson radical dimension: simple factors acting nontrivially on the first radical layer have total dimension at most twice the square of that dimension, and the inactive factors reduce to multiplicity matching. [Code hull antecedent](https://arxiv.org/abs/1905.00073) and [algebra TI classifications](https://arxiv.org/abs/1907.00309).

**Binary transporters.** A quadratic space can be marked at prescribed covectors using six extra forms with disjoint polar-rank tags. Intersections of polar supports recover a local pair of coordinate spaces and a shift operator. Fixing its cyclic vector fixes every marking coordinate. The last tag reads the marked cross terms. This gives an explicit search and exact counting transfer at the quadratic-space decision running time for Frattini-class-two 2-groups. A linear-size binary tensor encoding uses two further rank tags to recover the two original variable spaces by contraction after quotienting their joint support. Marked decisions and stabilizer orbit sizes recover the actual tensor transporters in time $2^{O(L^{3/2})}$ for concise total side length $L$, up to input polynomial factors. The unmarked binary decision bound and same-class Frattini search-and-count reduction have earlier derivations. [Quadratic-space decision algorithm](https://arxiv.org/abs/2610.00874).

**Prime-power lifting.** A transporter at level $p^j$ lifts exactly when the next discrepancy belongs to an affine orbit in the ambient tensor space modulo the image of the action derivative. Elements trivial at the residue level act by translations, so Gaussian elimination removes those translations before orbit enumeration. If the derivative kernel dimension is $\kappa_j$, the translation dimension is $s_j$ and the compressed orbit size is $o_j$, the successive stabilizer-order multiplier is $p^{\kappa_j-s_j}/o_j$. For a class-two odd-prime group use the liftable matrix action on each cyclic-coordinate quotient of its additive Baer type. With order $N$ and additive rank $r$, this gives time $N^{O(1)}p^{O(r^2)}$ for decision, search and exact counting, hence polynomial time whenever the sum of additive cyclic exponents is of order at least $r^2$. [Prime-power tensor setting](https://arxiv.org/abs/2611.00735).

</details>
<!-- grochow-probe-degrees:end -->


<!-- homotopy-binding-laws:start -->
- [Homotopy reconstruction and counting laws](HomotopyBindingLaws/HomotopyBinding.lean). The written proofs give a unique modular reduction of prime-to-p finite homotopy types, finite-dimensional reconstruction in marked slices, a gluing law with sharp quadratic precision for marked three-types, and exact decision and approximation cutoffs for multivariable cup-polynomial lifting. Lean verifies the interpolation and divisibility identities used in the counting arguments.
<!-- homotopy-binding-laws:end -->


<!-- tisl-character-observations:start -->
### Projective and pair-kernel determinant observations

[Lean lemmas for truncated local products and determinant multipliers](TISLCharacterObservations/TISLCharacterObservations.lean). The complexity reductions have written proofs. The unrestricted same-field forward reduction in [Open Question 1.9](https://arxiv.org/abs/2306.03135) remains open.

<details>
<summary>Full primary determinant tests and a same-field promised reduction</summary>

**Primary characters on projective blocks.** Over fixed $\mathbb F_q$, suppose each tensor leg has an intrinsic decomposition into blocks of logarithmic dimension, preserved by all ordinary transporters. On a local block a linear map has determinant equal to the product of its scalar multipliers at all projective-line representatives. This product is a character, is trivial on transvections, and gives the correct value on diagonal scalings because the number of lines with a specified first nonzero coordinate is a power of $q$. The sign of a block permutation comes from the pairs of odd-dimensional blocks. A polynomial-size relational structure on the local vectors and covectors recovers the full tensor transporter. This construction does not require the tensor itself to split into a tensor direct sum.

For a primary factor $m=\ell^a$ of $q-1$, the unit $z=1+t$ in $\mathbb F_\ell[t]/t^{m/\ell+1}$ has order $m$. Each site contributes a power of $z$, and the product function transforms by a constant encoding the full primary determinant. Expanding each local factor as one plus a multiple of $t$ expresses each coefficient using tests on at most $m/\ell$ sites. The corresponding cylinder-function space and its marked coefficients therefore have polynomial size. Compile these data to ordinary TI over $\mathbb F_\ell$ using the basis-explicit multilinear structure reduction. If $q-1$ is a prime power, one field instance suffices. In general, separate primary witnesses combine because a transporter determinant set is a coset of an abelian subgroup. The field instances can also be packed into a free-module tensor over the product of the prime fields. [Multilinear structures](https://arxiv.org/abs/1907.00309) and [tensor isomorphism over rings](https://arxiv.org/abs/2611.00735).

**Overlapping subspaces.** A covariant spanning list of small subspaces with bounded relation dimension also suffices. On the atom direct sum, sparse covectors supported on at most one more block than the relation dimension span the quotient dual. Their tensor evaluations give an exact finite encoding. The determinant on the original mode is the atom determinant divided by the determinant on its relation kernel, with the basis correction. For projective-line frames over $\mathbb F_3$, logarithmic relation dimension is also allowed when the dot hull is bounded. Record complementary lifts for all bounded tuples of signed coordinate functionals separating the hull. The binary observation applies to the resulting overlapping frames.

**Same-field determinant correction.** The left and right idealizer units and the common slice endomorphism units produce a computable determinant subgroup. Their generators come from field norms on simple factors raised to natural-module multiplicities. The radical units have determinant one. If this subgroup is full, ordinary and special-linear comparison agree, including a concise TI-complete family obtained by adjoining a path tensor. There is a different same-field branch: when every simple matrix order on the left and right is divisible by $q-1$, Malcev normalization and inner changes reduce the transporter to repeated multiplicity-space maps. Their determinants and the weighted block signs are neutral, so a basis offset, the unit subgroup, and one ordinary TI query suffice. This permits nonsplit residue fields, radicals and large multiplicity spaces. Rectangular matrix amplification yields concise TI-hard examples without a detached direct summand. The amplified determinant coset is the componentwise power image of the old coset times the new idealizer-unit subgroup. A schedule of amplifications reflects every SL test precisely when the products of their side multiplicities have joint gcd one with $q-1$.

**Pencil observers.** If the determinant of the square contraction pencil is $cP^h$ for $h\mid q-1$, the scalar class modulo $h$-th powers can be read without factoring. Evaluate at a nonzero value over an extension of degree coprime to $h$, take a field norm, and invert the degree in the class group. The result reads a pairwise product of transporter determinants. A set of such observations suffices with one ordinary TI query when the computable correction subgroup contains the common character kernel.

</details>
<!-- tisl-character-observations:end -->


<!-- lens-four-constructions:start -->
- [Four constructions for lifting problems](LensFourConstructions/LensFourConstructions20261203.lean). Written arguments eliminate an auxiliary Postnikov class, recover a finite homotopy type from its free loop space with a power operator, compute rational and prime-to-monodromy modular gluing ranks, and give a randomized approximation scheme for unmarked bilinear lift counts under a rank-spread promise. Lean verifies the equivalence of strict solution fibres under translation.
<!-- lens-four-constructions:end -->


<!-- tensor-orientation-periods:start -->
### Determinant shifts and rational tensor orbits

A coloring of a finite group has trivial right-translation stabilizer exactly when every shift of prime order changes some color. The [Lean proofs](TensorOrientationPeriods/OrientationPeriods.lean) verify this equivalence and the surjectivity of the abelian group map sending three sandwich parameters to their determinant exponents.

For ordered tensors over a fixed finite field, translating incomplete isomorphism comparisons by every determinant triple separates the special-linear classes exactly when their common coloring detects every prime-order shift in the quotient by the ordinary stabilizer determinant image. In a written application, the direct sum of the matrix multiplication tensors of types (t, t, t) and (t, t, 2t) has determinant image equal to three independent copies of the subgroup of t-th powers. Taking t = q − 1 gives the maximum possible number of rational orientations. After extension of degree k, the number of distinct classes among the original orientations is ((q − 1) / gcd(q − 1, k))³. The tensor applications have written proofs. The unrestricted polynomial reduction remains open.
<!-- tensor-orientation-periods:end -->


<!-- lens-four-frontiers:start -->
- [Lifting cutoffs, free-loop reconstruction, gluing tests and bilinear counts](LensFourFrontiers/LensFourFrontiers20261203.lean). The written proofs classify homogeneous first-Bockstein lifting over a point with a common even generator degree, establish free-loop cancellation for specified finite homotopy types, bound the size of complete gluing tests, and separate full from left-punctured bilinear approximation under a common minimum-rank promise. Lean verifies the finite interpolation identity used in the gluing proof.
<!-- lens-four-frontiers:end -->


<!-- lens-infinite-tests:start -->
- [Infinite families of tests](LensInfiniteTests/LensInfiniteTests20261203.lean). The written proofs recover odd-order finite homotopy types from unweighted counts, give uniform approximation bounds for bilinear rank tests, compile signed integral difference systems to a common finite precision, and classify the homomorphism problems of functional digraphs by their finite orbit lengths. Lean verifies the minimal-divisor criterion used in the classification.
<!-- lens-infinite-tests:end -->


<!-- lens-uniform-tensor-covers:start -->
- [Uniform covers for special-linear tensor isomorphism](LensUniformTensorCovers/Proof.md). Finite separating subfamilies, an exact determinant cutoff for products of finite fields, and a polynomial comparison for mixtures with small residual blocks.
<!-- lens-uniform-tensor-covers:end -->


<!-- lens-effective-closure:start -->
### Effective closure in the Complexity Lens

Four polynomial-time criteria replace infinite test families by computable finite data. [Framed tensor observations](LensEffectiveClosure/LensEffectiveObservers20261203.lean) recover the two unknown changes of basis by linear span. [Unmarked centroid blocks](LensEffectiveClosure/LensCentroidDecomposition20261203.lean) give exact classification and recovery with a cyclic mode over a truncated-polynomial centroid, with bounded comparison for the remaining small blocks. [Intrinsic tensor lines](LensEffectiveClosure/LensScalarCover20261203.lean) give Smith-form tests, descent along coprime extension degrees, and an explicit family with extension period two. [Weighted gluing](LensEffectiveClosure/LensWeightedGluing20261203.lean) recovers all boundary signature classes, and hence connection-matrix rank for gluing-closed families, from a polynomial-time computation.

The algorithmic and geometric proofs are written in the Lean source comments. Lean checks the finite word cutoff, selected-state closure, orthogonal cross terms, the multiplicative Bézout step, and the additive rule criterion.
<!-- lens-effective-closure:end -->


<!-- lens-test-closures:start -->
- [Four results on infinite families of tests](LensTestClosures/LensTestClosures20261203.lean). Written proofs give the common-modulus arity cutoff for bounded-coefficient integer systems, the one-to-two generator transition for connected permutation targets, free-loop cancellation for specified mixed-order homotopy types, and exact bilinear counting under slice and separator bounds. Lean verifies the divisibility step that recovers low-precision Smith coordinates.
<!-- lens-test-closures:end -->


<!-- alternating-tensor-orientation:start -->
- [Alternating forms and tensor orientation](AlternatingTensorOrientation/Proof.md). Over the field of three elements, seven single-map orientation comparisons of concise alternating trilinear forms with scalar centroid suffice for unrestricted special-linear tensor isomorphism. The same-field reduction to ordinary tensor isomorphism remains open.
<!-- alternating-tensor-orientation:end -->


<!-- cubic-tensor-transport:start -->
- [Cubic paths and tensor orientation](CubicTensorTransport/Proof.md). A fixed polynomial-path criterion tests determinant-one transport in all dimensions. Compatible groups of bounded-degree paths are classified by invariant flags. The same-field reduction to ordinary tensor isomorphism remains open.
<!-- cubic-tensor-transport:end -->


<!-- pair-transporter-signs:start -->
- [Which transporter signs survive linearization?](PairTransporterSigns/Proof.md) Signed slice counts distinguish all 14 special-linear orbits within the 8 ordinary orbits of ternary two-by-two-by-two tensors. The general affine-span formula and an even matrix multiplication example describe the scope in larger formats. Includes an [exhaustive check](PairTransporterSigns/Enumeration.md). The unrestricted reduction remains open.
<!-- pair-transporter-signs:end -->


<!-- cohen-lenstra-tensor-curve-crossovers:start -->
- [Integral matrix multiplication genera and class-group point counts](CohenLenstraTensorAndCurveCrossovers/IntegralMatrixMultiplicationGenera.md). The written proofs classify ordinary, special-linear and free-module tensor genera and realize quadratic class-group torsion by point counts on smooth curves and binary rank-two matrix completions. The [counting reduction](CohenLenstraTensorAndCurveCrossovers/CountingRankTwoCompletions.md) preserves Boolean solution counts in the stated characteristics and proves counting completeness for a fixed bounded-integer model. The asymptotic transfers use the stated arithmetic inputs.
<!-- cohen-lenstra-tensor-curve-crossovers:end -->


<!-- lens-loop-cancellation:start -->
- [Free-loop cancellation at every prime for twisted infinite loop targets](LensLoopCancellation/Proof.md). Equivalent free loop spaces force equivalent targets for finite unions of torsors under bundles of infinite loop spaces over finite classifying spaces, at every prime including 2, by a real growth argument on torus mapping counts. The unrestricted case is reduced to an open expolynomiality question. Written proof, not independently audited.
<!-- lens-loop-cancellation:end -->


<!-- airr-crossovers:start -->
- [Crossovers with the AIRR archive](AIRRCrossovers/README.md). 49 records from the AIRR archive were checked by hand and crossed with recent results. Small Coppersmith–Winograd tensors have asymptotic rank strictly above q+1 for every q ≥ 2, assuming the rectangular matrix-multiplication exponent. Deciding whether a structure is an abelian heap is NP-complete, which answers a question of Bodirsky–Weiß. Also: the 3-dimensional permanent and the hyperdeterminant over every field, monotone counting circuits for Hamiltonian cycle, and where Dedekind GRH enters Koiran's AM argument (sketch). Written proofs, not independently audited.
<!-- airr-crossovers:end -->


<!-- problem-classes-common-domain:start -->
- [Problem classes over a common domain](ProblemClassesOverACommonDomain/Proof.md). Problems sharing their inputs are characters of the probe monoid, told apart by their values. Mixtures decompose for an exact observer, comparison is target isomorphism, and restricting the domain is an adjoint change of variable. Counting homotopy classes of maps is equivalent to weighted counting into the free loop components. Written proofs, not independently audited; the general theorems are classical arguments. [Tractable regions](ProblemClassesOverACommonDomain/TractableRegions.md): the tractable problems of a relational class are the points on one face of a cone of linear inequalities among homomorphism counts (given the Dyer–Richerby dichotomy), and hardness is prime for products.
- [Problem classes: four further laws](ProblemClassesFurtherLaws/README.md). Four laws, crossed with the defect-order, Fourier-square, high-girth Weak ETH and regular-graph folders:
  - cycle-weighted permanents form a counting class, with a dichotomy (FP iff a rescaled determinant), a face cut out by linear deficiencies, and no hardness cancellation in fixed finite mixtures;
  - an integrality law for local Smith counts, which separates them from the tractable face (S₃ cosets give the ratio 3/2);
  - an exact unconditional phase diagram min(θ, 1−γ) for the high-girth SAT family, with counting, and a near-unanimity backdoor exchange rate;
  - the coordinate ring of homomorphism counts on d-regular inputs, plus the law that polynomial relations on sum-closed target sets are linear.

  Written proofs, not independently audited. The dichotomy's hardness at cycle weight −2 reduces to the open Mertens–Moore conjecture on the fermionant, so that corner is ⊕P-hard only.
<!-- problem-classes-common-domain:end -->


<!-- phase-diagrams-of-tensor-problems:start -->
- [Phase diagrams of tensor and isomorphism problems](PhaseDiagramsOfTensorProblems/README.md). Complexity phase diagrams applied to tensor isomorphism, group isomorphism, tensor rank and orbit problems. Seven natural families share one universal band of intermediate degrees (conditional). The degree of 3-TI depends only on the smallest leg. Orbit problems split into linear, forms and bilinear phases. The asymptotic spectrum is blind to Galois twists. Classical groups leave three open corners (SL, Ω, SU). Top results independently audited; corrections applied.
<!-- phase-diagrams-of-tensor-problems:end -->


<!-- lens-literature-closures:start -->
- [Open problems from the literature, attacked with complexity lenses](LensLiteratureClosures/README.md). The extension dichotomy, complexity lenses, counting cutoffs, the face description and phase diagrams, aimed at problems posed by other authors. Results: a counterexample to Rowell's Conjecture 3.2(b), assuming FP ≠ #P (link groups into D8 or Q8 are #P-hard); a dichotomy for counting surjections onto finite groups; partial answers to questions of Vokřínek, Chen–Larose, Bodirsky–Weiß and Kuperberg–Samperton; problems found already solved elsewhere are listed. Written proofs, not independently audited.
<!-- lens-literature-closures:end -->


<!-- top-thirty-extensions:start -->
- [Extensions of four Top-30 results](TopThirtyExtensions/README.md). A Noetherian-chain frame lemma and a self-contained proof of Manin's Conjecture 7.2, and the sharp extension threshold from Manin's Theorem 8.1. The complex Hanner (Steinhaus) inequality for 0 < p < 1, its exact equality cases, rotation-invariant variables, and minimality of Steinhaus sequences. Nondeterministic canonical forms: Ker(FP) ⊆ CF(NPSVt) iff NP = coNP, relative to every oracle (balance threshold: sketch). A selected-sum bound for tuples whose proper subtuples are unbiased (unconditional trace inequality: open). Written proofs, not independently audited.
<!-- top-thirty-extensions:end -->


<!-- manin-extension-complexity-and-fibrewise:start -->
- [Manin's extension problem: dimension four, fibrewise lifting, and further results](ManinExtensionComplexityAndFibrewise/README.md). Partly duplicates earlier repository results: the four-dimensional trichotomy is a second proof of [ManinExtensionComplexity](ManinExtensionComplexity/README.md), the nilpotent-target thresholds reprove [VirtuallyNilpotentExtension](VirtuallyNilpotentExtension/README.md), and the affine-linear decidable fibrewise case is an independent derivation of a known result (precedent Epelbaum, arXiv:2406.07788). New items: an explicit Pontryagin-square cochain formula and CSP hardness route (S² ∪_{4η} e⁴ is NP-complete, S² ∪_{2η} e⁴ is in P); coefficients ±1 in the finite-image dichotomy over finitely generated rings R ≠ Z; lifting is undecidable even when base and fibre are H-spaces, and deciding whether a degree-6 class is a cup product of degree-3 classes is undecidable; an erratum to Manin's Lemma 3.4 and the history of his withdrawn Lemma 7.2. An earlier claim of a general fibrewise threshold r_f = d_f + 1 is retracted. Written proofs, independently re-derived once, not peer reviewed; the files on non-simply-connected targets and on unknown counts are written, audit pending.
<!-- manin-extension-complexity-and-fibrewise:end -->


<!-- sol-group-exponent-windows:start -->
- [Exponent windows for equations in the Sol lattice](SolGroupExponentWindows/README.md). Multiplication on exponents is definable by equations in the Sol lattice exactly when one definable "exponential window" exists, and Lucas and Fibonacci residues are definable. Linear boundedness, which would rule such a window out, is left open, as is the Gray–Levine question itself. Informal proofs, not independently audited.
<!-- sol-group-exponent-windows:end -->


<!-- fourier-square-spectra:start -->
**Berezin spectra of deformed Fourier squares.** Exact generic isospectral fiber sizes, their quotient by Hadamard equivalence, and all maximum-defect parameters for odd prime Fourier factors. [Written proofs](FourierSquareSpectra/README.md)
<!-- fourier-square-spectra:end -->


<!-- pbqp-fallout:start -->
- [Consequences of P = BQP](PBQPFallout/README.md). Radical-circuit minimal polynomials, conditional deterministic matching and stabilizer recovery, distributed Bell sampling, and precision results for normalized Turaev–Viro invariants with Lean-checked rounding inequalities.
<!-- pbqp-fallout:end -->


<!-- pbqp-readout-and-compilation:start -->
- [Two-copy quantum readout and exact reconstruction](PBQPReadoutAndCompilation/README.md). The written proofs give a polynomial decoder with #P-complete mean ambiguity, a bounded real-root reconstruction theorem, optimal Clifford support, and advice and verification results. The local readout algebra is checked in Lean.
<!-- pbqp-readout-and-compilation:end -->


<!-- p-bqp-conditional-report:start -->
- [Consequences of P = BQP](PBQPConsequences/Report.md). An expository report proving conditional results for total decision problems, factoring, and discrete logarithms, with the scope of the promise, sampling, and hierarchy implications.
<!-- p-bqp-conditional-report:end -->


<!-- hypoworlds-revival:start -->
- [HypoWorlds revival](HypoWorldsRevival/README.md). A source-checked atlas of conditional complexity consequences, historical theorem attributions, and separate total-language, promise, and sampling worlds.
<!-- hypoworlds-revival:end -->


<!-- tensor-determinant-powers:start -->
- [Synchronized scalar determinant corrections](TensorDeterminantPowers/DeterminantPowers.lean). The Lean theorem characterizes when individual power equations in a commutative group admit simultaneous solutions whose product is one, and proves the Bézout correction.
<!-- tensor-determinant-powers:end -->


<!-- weak-eth-high-girth:start -->
- [A high-girth target equivalent to refuting Weak ETH](WeakETHHighGirth/README.md). A quantitative reduction in both directions, an independent Lean check of Boolean implication projection, and conditional counting, machine-simulation and lower-bound routes.
<!-- weak-eth-high-girth:end -->


<!-- fixed-slice-rank-identities:start -->
- [Transporter rank and period identities](FixedSliceTransporterTransfers/TransporterRankCertificates.lean). Lean proofs for the weighted corner dimension criterion and Frobenius period comparison.
<!-- fixed-slice-rank-identities:end -->


<!-- spinor-moment-stability:start -->
### Spinor moment stability

[Sharp stability for the four-doublet spinor moment](SpinorMomentStability/Proof.md) gives optimal exponents of 1/4 at ranks two and three and 1/2 at rank four. The [rank-four tail estimate](SpinorMomentStability/RankFourTail.md) is uniform in the last-factor dimension. The companion [orbit distance formula](SpinorMomentStability/FixedModeOrbitDistance.md) computes the exact orthogonal or unitary squared distance in polynomial bit time when the first two dimensions are fixed.
<!-- spinor-moment-stability:end -->


<!-- combinatorial-proof-transfers:start -->
- **[Combinatorial proof transfers](CombinatorialProofTransfers/README.md)**. Exact isolation of a subgraph count in connected regular graphs, characteristic-dependent slice-rank rates for affine lines and fixed-union sunflowers, linear edit stability from Turán moments, and parsimonious binary rank-two matrix completion. Written proofs with Lean component checks.
<!-- combinatorial-proof-transfers:end -->


<!-- arxiv-extensions-20261204:start -->
### Extensions of recent arXiv results

Complete written proofs with references to the results they extend.

- [Single equations in Baumslag–Gersten groups](ArxivExtensions20261204/BaumslagGerstenSingleEquation.md). Fixed-template computably enumerable completeness for every parameter d ≥ 2, and a fixed smooth homology 4-sphere extension problem.
- [Temporal homomorphism counting](ArxivExtensions20261204/TemporalHomomorphismDichotomy.md). A parameterized dichotomy for loopless multigraph pattern classes with arbitrary temporal orders, and fixed-parameter tractable stars of unbounded toadwidth.
- [Contraction of the asymptotic tensor spectrum](ArxivExtensions20261204/SpectrumContraction.md). A strong deformation to every singleton flattening rank, natural for characteristic-zero field embeddings.
- [The flagged tetrahedral SIC](ArxivExtensions20261204/FlaggedTetrahedralSIC.md). The exact depolarizing visibility for projective simulation in every dimension, with a transition at dimension 49.
- [Two-qubit anticorrelations](ArxivExtensions20261204/TwoQubitAnticorrelations.md). A matrix characterization and pure-strategy rigidity, with exact certification of each pure entangled two-qubit state from three outcomes per party.
- [Weighted theta networks](ArxivExtensions20261204/ThetaCircuitComplexity.md). Exact division-free circuit complexity up to a graph-dependent factor, with matching matrix-multiplication specializations.
- [Two-terminal circuit composition](ArxivExtensions20261204/TwoTerminalCircuitComposition.md). A sharp division-free composition bound for arbitrary branches with generic transfer matrices, with an integral cut certificate.
- [Spherical sums with fixed fourth moment](ArxivExtensions20261204/SphericalFourthMomentExtremizers.md). Sharp maxima and minima for all even moments of order at least six, in every spherical dimension.
- [Character dimensions for 3-manifolds](ArxivExtensions20261204/NonorientableCharacterDimensions.md). Higher-rank component dimension bounds under closed peripheral constraints, including mixed torus and Klein-bottle boundaries.
<!-- arxiv-extensions-20261204:end -->


<!-- manin-lens-combinatorial-transfers:start -->
- **[Combinatorial transfers to Manin and the Complexity Lens](ManinLensCombinatorialTransfers/README.md)**. Exact surgery costs from slice rank, relative extension counts from rank-two completion and affine schemes, sharp dimension-four separation of marked counts, and quantitative stability of the tractable face. Written proofs with Lean component checks.
<!-- manin-lens-combinatorial-transfers:end -->


<!-- hexagon-research-extensions:start -->
### Extensions of recent results in proof complexity, completion, quantum measurements, and tensor rank

- [Transversal Putinar degree](HexagonResearchExtensions/TransversalPutinar.md) proves the Baldi–Kočvara lower bound at general transversal corners. [Restricted box facet products](HexagonResearchExtensions/BoxFacetRates.md) gives the sharp degree exponent for every downward-closed family of allowed lower-facet products.
- [A one-entry rank-two completion family](HexagonResearchExtensions/OneEntryRankTwo.md) gives c.e.-complete feasibility with a fixed mask, smooth geometrically integral completion schemes, and points at every completion of the ground field, using a Diophantine definition of the integers in that field. [Sparse rank-three completion](HexagonResearchExtensions/SparseRankThree.md) realizes arbitrary finitely presented affine schemes over the integers exactly, using binary observations of maximum degree seven.
- [Product measurement compatibility](HexagonResearchExtensions/ProductCompatibility.md) determines the full generalized-visibility region for synchronized products of algebraic three-fold unbiased triples. [Scalar-pair classification](HexagonResearchExtensions/ScalarPairClassification.md) classifies the rank-two four-outcome scalar-pair sector and determines the Clifford structure for real scalar transition pairs.
- [Graph-tensor routing](HexagonResearchExtensions/GraphTensorRouting.md) gives exact asymptotic ranks for weighted Cartesian complements and for a dense family with rank exponents strictly above every flattening bound.
<!-- hexagon-research-extensions:end -->


<!-- balanced-tensor-determinant-reductions:start -->
### Balanced tensor determinant reductions

[A balanced embedding](BalancedTensorDeterminantReductions/BalancedEmbedding.md) preserves arbitrary determinant-character comparisons while producing nonlinear rank divisors and large uncancelled transpose blocks. [Quadratic and transpose gluing](BalancedTensorDeterminantReductions/QuadraticTransposeGluing.md) gives a new one-instance reduction on a balanced family with trivial strict determinant corrections. The [factor-field](BalancedTensorDeterminantReductions/RankDivisorBeyond.md), [centralizer](BalancedTensorDeterminantReductions/TransposeBeyond.md), and [Frobenius](BalancedTensorDeterminantReductions/ArithmeticBalanced.md) proofs establish further exact algorithms on their stated families.
<!-- balanced-tensor-determinant-reductions:end -->


<!-- portfolio-crossover-theorems-ii:start -->
- [Crossover theorems II](PortfolioCrossoverTheoremsII/README.md). The collection proves an exact quadratic phase delay in quantum memory, one-unknown and uniformly mixing identifiability results, marked Nil universality, genuine multipartite entanglement undecidability, coherent congruence transport with special-linear Hasse failure and exact finite-field transporter counts, and logarithmic-space generator-lift counts.
<!-- portfolio-crossover-theorems-ii:end -->


<!-- manin-lens-combinatorial-advances:start -->
- **[Further combinatorial transfers to Manin and the Complexity Lens](ManinLensCombinatorialAdvances/README.md)**. Parsimonious integral extension counts into S², closed rational homology spheres with exact graph-count probes, unrestricted and simultaneous surgery budgets, and sharp weighted Lens stability. Written proofs with Lean component checks.
<!-- manin-lens-combinatorial-advances:end -->


<!-- hexagon-geometry-and-proofs:start -->
### Contact stars, tensor stabilization, and algebraic proof degree

- [Two contact stars](HexagonGeometryAndProofs/TwoContactStars.md) proves the Hilbert-function and Gorenstein conjecture for disjoint contact stars and computes the Hilbert function with shared hyperplanes. [Three contact stars](HexagonGeometryAndProofs/ThreeContactStars.md) gives an exact three-subspace formula and proves the generic fat-point correspondence.
- [Tensor-wire stabilization](HexagonGeometryAndProofs/TensorWireStabilization.md) gives sharp logarithmic convergence for simultaneous bipartite wires and a flattening-gap condition for exact equality at finite wire width.
- [Bell certificate degrees](HexagonGeometryAndProofs/ConstantRelativeBellGap.md) gives exact degree regimes at constant relative quantum–classical gap and a linear-degree family throughout a fixed fraction of that gap. [Polar graph certificates](HexagonGeometryAndProofs/PolarGraphSoSDegree.md) gives linear degree bounds in the stated congruence classes.
- [Coupled matrix certificates](HexagonGeometryAndProofs/CoupledMatrixCertificates.md) gives linear certificate-degree lower bounds for explicit irreducible spectrahedral pencils. [Directed path certificates](HexagonGeometryAndProofs/PathCertificates.md) computes exact Nullstellensatz degree and source-multiplier support for acyclic path systems.
<!-- hexagon-geometry-and-proofs:end -->


<!-- arxiv-extensions-20261204-second:start -->
### Further extensions of recent arXiv results

Written proofs with the exact statements and references to their source results.

- [Finite nonabelian lamps](ArxivExtensions20261204Second/FiniteDihedralLampUndecidability.md). Fixed-template Diophantine undecidability for finite lamps including S₃, D₈ and Q₈, with only one free height over the integers.
- [Finite-field algebra canonization](ArxivExtensions20261204Second/FiniteFieldAlgebraCanonization.md). A canonical basis on a deterministically recognizable family of uniform positive density in every finite field and dimension at least four.
- [Fisher information on unitary orbits](ArxivExtensions20261204Second/OptimalOrbitFisher.md). The exact optimal worst-direction Fisher ratio for every nontrivial spectrum, attained by Haar readout and approached by finite basis mixtures.
- [Solvable shifts for finite abelian lamps](ArxivExtensions20261204Second/AffineRankOneLamplighter.md). An effective description of all solvable translation parameters on an affine integer line for finite abelian lamps of squarefree exponent.
- [Strict temporal multigraph counting](ArxivExtensions20261204Second/StrictTemporalMultigraphDichotomy.md). A dichotomy for injective total edge orders, via recovery of time-equality profiles from strict counts.
- [Even-order projective designs](ArxivExtensions20261204Second/EvenDesignFisherBounds.md). Strictly improved universal Fisher-information bounds in every dimension and every even order of at least four.
- [Iterated Ferrers products](ArxivExtensions20261204Second/FerrersProductGeometry.md). Exact geometric rank, point-count polynomials and maximal components for products of nested-support matrix spaces.
- [Abelian Cayley table certificates](ArxivExtensions20261204Second/AbelianCayleyCertificates.md). Sharp square-root certificate complexity and depth-two upper bounds on valid group tables.
<!-- arxiv-extensions-20261204-second:end -->


<!-- split-balanced-tensor-orientation:start -->
### Split balanced tensor orientation

[A split-divisor embedding](SplitBalancedTensorOrientation/SplitStalledEmbedding.md) preserves arbitrary determinant-character comparisons and gives balanced pencils with a large transpose remainder. [Rank completion](SplitBalancedTensorOrientation/DivisorCore.md), [the diagonal-map reduction](SplitBalancedTensorOrientation/TransposeCore.md), and [joint idealizer tests](SplitBalancedTensorOrientation/ArithmeticCore.md) give further same-field reductions on the stated balanced families.
<!-- split-balanced-tensor-orientation:end -->


<!-- manin-lens-structural-transfers:start -->
- **[Structural transfers to Manin and the Complexity Lens](ManinLensStructuralTransfers/README.md)**. Undecidable marked surgery on one fixed closed source, strict diagrams of extensions into S², exact marked graph counts on one fixed closed target, and deterministic sharp weighted Lens repair. Written proofs with Lean component checks.
<!-- manin-lens-structural-transfers:end -->


<!-- portfolio-crossover-theorems-iii:start -->
- [Crossover theorems III](PortfolioCrossoverTheoremsIII/README.md). Exact local-ring and finite-field determinant counts, sparse rank-three universality, Dehn-filling extensions, quantum interval and qubit entanglement, coercive Hamiltonian identifiability, characteristic profiles of proof degree, and Clifford sixth moments.
<!-- portfolio-crossover-theorems-iii:end -->


<!-- manin-lens-coherent-extensions:start -->
- **[Coherent extension on periodic spaces](ManinLensCoherentExtensions/CoherentExtensions.md)**. A fixed sphere probe realizes every computable pruning rank. Extension on fixed cyclic covers and integral rank-three Gram completion are lightface analytic-complete even when every finite window extends. The full integral matrix and Heisenberg solution spaces realize the branches of any recursive tree times Baire space. Written proofs and three Lean-checked component theorems.
<!-- manin-lens-coherent-extensions:end -->


<!-- manin-lens-exact-branch-spaces:start -->
- **[Exact branch spaces and the affine threshold](ManinLensExactBranchSpaces/ExactBranchSpaces.md)**. One affine relation per phase has split lattice fibers. Two stationary affine alternatives realize every effectively closed Baire-space witness set exactly. Applications give a unique integral rank-three Gram completion of halting-set degree, exact relative classes into the sphere, and a sharp Smith invariant for the number of hidden coordinates. Written proofs and six Lean-checked component theorems.
<!-- manin-lens-exact-branch-spaces:end -->


<!-- weak-bsd-known-consequences:start -->
- **[Weak BSD over Q: consequences of known theorems, and dead routes](WeakBSDKnownConsequences/README.md)**. The conjecture remains open and no case of analytic rank at least 2 is proved. Recorded: rank is at most the analytic rank whenever one Selmer corank is at most 3, hence for more than 99.19% of curves by height; the shape of any counterexample; the exact missing inputs of the Iwasawa route; the logical form of each half; and the routes tried, with the reason each fails. Written proofs, one internal hostile read, likely folklore.
<!-- weak-bsd-known-consequences:end -->


<!-- manin-lens-observation-faces:start -->
- **[Which phase diagrams can a closed witness relation have?](ManinLensObservationFaces/ManinLensObservationFaces.lean)** Two propagation laws classify every finite diagram of closed, nonclosed F-sigma and non-F-sigma analytic projections on binary, integer-tagged binary and Baire tracks. The phase changes determine the least track types. All admissible diagrams can occur on the same joint solution space, and all proper determinant-coordinate views can hide the entire diagram. Written proofs with five Lean-checked component theorems.
<!-- manin-lens-observation-faces:end -->


<!-- manin-threshold-companions:start -->
- **[Companions to Manin's extension threshold](ManinThresholdCompanions/README.md)**. Rational points on projective varieties are many-one equivalent to Hilbert's tenth problem over Q (known from Poonen 2009 and an earlier package here; reproved in a few lines), so infiniteness of the set of homotopy classes into an even sphere is exactly that problem at the threshold dimension. Finiteness is decidable in every dimension for targets with odd rational homotopy. Extension into complex projective n-space with one top cell is one integer equation of degree at most n+1. At the cutoff, extension into every finite Postnikov target is solvability of explicit polynomial systems over the profinite integers and is decidable, while integral extension is their solvability over the integers. Fixed points make cyclic prime-order equivariant extension halting-complete unless the fixed-set inclusion is rationally an H-map. Constant-free equations are undecidable in every finitely generated virtually nilpotent group that is not virtually abelian. Integer bilinear systems are decidable with at most two unknowns on one side and undecidable from twelve, with three already containing integer points on plane curves. For multiplication in a non-commutative ring the bilinear problem equals the Diophantine problem with constants exactly when the ring is directly finite, and is undecidable for every group ring over an infinite coefficient ring of finite type. Written proofs, informal, not independently audited; several statements are conditional on named inputs.
<!-- manin-threshold-companions:end -->


<!-- frontier-theorems-20261204:start -->
- [Signed Ising factors on trees](FrontierTheorems20261204/SignedIsing.md). Exact homogeneous threshold for both signs and an equivariant sampler for arbitrary edge couplings up to the critical magnitude on bounded-degree trees. Written proof using ferromagnetic observation recovery, with the finite sign-mixture identity checked in Lean.
- [Frankl majorities at height six](FrontierTheorems20261204/FranklHeightSix.md). Strict majority with all co-singletons and either a triangle-free missing-pair graph or the stated rank-two size and pair-count bound. Written proof and exact arithmetic.
- [Rational cosets and multiplication orbits](FrontierTheorems20261204/RationalFibers.md). Sufficient conditions for subsequential equidistribution, including arbitrarily sparse digit masks. Written proof.
- [Helicity bound for the Hopf pullback](FrontierTheorems20261204/HopfPullbackHelicity.md). Signed-volume bound under a bounded-primitive hypothesis on a base area form. Written proof.
<!-- frontier-theorems-20261204:end -->


<!-- finite-math-notes-20261204:start -->
- [Local motion planning on finite circles](FiniteMathNotes20261204/LocalMotionPlanners.md) characterizes admissible open domains and computes the minimum number of domains when every rule must be constant on the diagonal.
- [Restricted multisets and necklaces](FiniteMathNotes20261204/NecklaceCounts.md) gives the exact count difference by weight and residue and classifies equality for prime lengths and for odd lengths with an odd prime alphabet.
- [Odd subtraction games with one pass](FiniteMathNotes20261204/OddSubtractionPass.md) gives the Grundy values and sharp thresholds for both pass conventions. [Wall–sink duality](FiniteMathNotes20261204/WallSinkDuality.md) proves the reflection identity for all additive three-move rulesets.
- [Generalized pancake cycles](FiniteMathNotes20261204/PancakeCycles.md) determines the odd girth of the undirected graphs and the short directed cycle lengths for two pancakes. [Directed odd girth](FiniteMathNotes20261204/DirectedOddGirth.md) gives the corresponding exact classification for directed graphs.
<!-- finite-math-notes-20261204:end -->


<!-- finite-math-lean-20261204:start -->
- [Odd subtraction games with one pass](FiniteMathLean20261204/OddSubtractionPass.lean) formalizes the formulas and boundary conditions when the pass is available precisely at heaps admitting a subtraction. [Generalized pancake graphs](FiniteMathLean20261204/PancakeNineCycle.lean) formalizes the nine-cycle construction, the parity transfer, and two-pancake consequences.
<!-- finite-math-lean-20261204:end -->


<!-- mathematical-crossovers:start -->
## Mathematical crossovers

- [Fourier holonomy and maximum defect](MathematicalCrossovers/FourierHolonomy.lean) gives a tight frame and an exact phase-group classification. The Fourier square on a 9-element vector space has 3²⁸ normalized maximum-defect parameters.
- [Determinant-one quiver equivalence](MathematicalCrossovers/QuiverDeterminants.lean) gives exact orbit splits and extension periods, with polynomial extension-degree bounds for full special-linear equivalence of two-slice tensors.
- [Fractional biclique covers](MathematicalCrossovers/FractionalCover.lean) gives sharp-order compression below fractional cover cost four.
- [Cauchy permanents](MathematicalCrossovers/CauchyPermanent.lean) gives a leading congruence from sorted p-adic input orders and exact valuation criteria.
- [Fair reflected channels](MathematicalCrossovers/FairReflectedChannels.lean) gives an exact cone criterion, matching proper-coordinate marginals, and a [sharp synchronization distance](MathematicalCrossovers/RotatedTriangle.lean).
- [Bounded-head lifts](MathematicalCrossovers/BoundedHeadLifts.lean) counts and constructs anchored epimorphic lifts in polynomial Cayley-table time for bounded simple head multiplicity.
- [Signed Schatten moments](MathematicalCrossovers/SchattenMoments.lean) gives one ordering with sharp fourth-moment prefix bounds for equal-norm matrices.

The files include written proofs and Lean companions for the cyclic multiplier, determinant correction, weighted antichains, integer permanent congruences, fair reflection, sharp three-spin distance, and uniform subset deletion.
<!-- mathematical-crossovers:end -->


<!-- mathematical-crossovers-ii:start -->
## Mathematical crossovers II

- [Copositive-plus matrices](MathematicalCrossoversII/CopositiveKernel.lean) gives an exact reduction at maximal nonnegative kernel support, the quadratic loss on an enlarged simplex, and a sharp zero-support bound.
- [Graph spectral shifts](MathematicalCrossoversII/StronglyRegularShift.lean) gives the exact positive-semidefinite-plus-nonnegative threshold for triangle-free strongly regular graphs, complementing the odd cycle calculation.
- [Buffered Ritz values](MathematicalCrossoversII/RitzTransferMoments.lean) gives a sharp exponent from the transfer recurrence, with a refinement for fixed poles.
- [Cyclic pencil orientation](MathematicalCrossoversII/CyclicDualCancellation.lean) reduces to one ordinary tensor comparison when the residual dual width is logarithmic.
- [Cyclotomic field recovery](MathematicalCrossoversII/CyclotomicRecovery.lean) reconstructs field operations and counts labelings of complete character arrays with independent row and column multipliers.
- [Compressed binomial products](MathematicalCrossoversII/CompressedBinomialDifference.lean) gives a polynomial-bit leading-term algorithm for their difference and a canonical multiplicative normalization.
- [Finite-group extensions](MathematicalCrossoversII/SubnormalAndHeisenberg.lean) gives conditions for exact anchored epimorphism counting and classifies Heisenberg scalar-extension profiles.

The global statements have written proofs. The Lean companions check supporting statements.
<!-- mathematical-crossovers-ii:end -->


<!-- ising-factor-extensions-20261204:start -->
- [Undecidable Ising factor existence](IsingFactorExtensions20261204/UndecidableIsingFactors.md). Co-r.e.-complete factor-of-IID existence on one fixed 12-regular tree with rational coupling descriptions. A second fixed graph uses only nonzero bonds. The proof includes a bilinear-system reduction and a decision procedure for equality of the represented laws.
- [Finite cells and random bonds](IsingFactorExtensions20261204/CellsAndRandomBonds.md). Exact thresholds for two-terminal replacements, joint sampling with IID disorder, and sampling from supplied signed saturated-diluted disorder.
- [Critical local recovery](IsingFactorExtensions20261204/CriticalLocalRecovery.md). A sharp-order pointwise recovery lower bound at both signed Ising endpoints, with a Gaussian factor attaining this order.
- [Twisted multistate broadcasts](IsingFactorExtensions20261204/TwistedBroadcasts.md). A four-state polytope with equivariant sampling and exact thresholds for coupled four-state and binomial count chains.
- [Matrix Gaussian broadcasts](IsingFactorExtensions20261204/GaussianBroadcast.md). A local positive-semidefinite sufficient condition for a linear factor, with the scalar information recurrence verified in Lean.
- [Supplied Gaussian observations](IsingFactorExtensions20261204/PlantedPosteriors.md). Exact posterior sampling at the signed critical coupling for planted fields, including adaptive observation transcripts.
The probabilistic and computability theorems have written proofs.
<!-- ising-factor-extensions-20261204:end -->


<!-- mathematical-crossovers-iii:start -->
## Mathematical crossovers III

- [Protected matrix-field repair](MathematicalCrossoversIII/ProtectedMatrixRepair.lean) gives an inclusive criterion for invertible perturbations of prescribed determinant sign and an exact criterion for variable multiples of a partial isometry.
- [Spherical repair costs](MathematicalCrossoversIII/SphericalRepairCost.lean) identifies the exact distance to the obstructed orientation for scaled radial projectors.
- [Clone-free normalized quartics](MathematicalCrossoversIII/CloneFreeQuartic.lean) computes the exact sphere minimum from the clique number and gives a positivity reduction in dimension twice the number of graph vertices.
- [Full-support determinant subgroups](MathematicalCrossoversIII/FullSupportDeterminants.lean) gives explicit tensors for the four missing lines over F₄ and extends the many-one ordering to all 28 determinant subgroups.
- [Skew tableaux in logspace](MathematicalCrossoversIII/SkewTableauxLogspace.lean) allows inner Durfee rank up to 2^{O(√log N)} via modular small determinants.
- [Weighted graph recovery](MathematicalCrossoversIII/WeightedBoundedDegree.lean) gives a finite-alphabet criterion from bounded-degree homomorphism sums, with near-matching examples.
- [Commuting path counts](MathematicalCrossoversIII/CommutingPathCounts.lean) recover factorization types, including multiplicities, and give a rational zeta product and an arithmetic-equivalence criterion.
- [Sublinear Frobenius pinning](MathematicalCrossoversIII/SublinearFrobeniusPinning.lean) restricts semilinear code equivalences to a prescribed Galois coset with sublinear additive dimensions and an exact witness-extension count.

The main results have written proofs. The Lean companions check supporting statements.
<!-- mathematical-crossovers-iii:end -->


<!-- hexagon-synthesis:start -->
### Research theorems connected to Hexagon papers

- [Undecidable extension in one hyperbolic Dehn-filling family](HexagonSynthesis/DehnFillingExtension.md).
- [Spherical Hanner inequalities and equality in tracial algebras](HexagonSynthesis/TracialSphericalHanner.md).
- [Asymptotic rank of determinants and permanents with an added wire](HexagonSynthesis/WireStabilization.md).
- [White noise for synchronized Pauli measurements](HexagonSynthesis/PauliDistanceNoise.md).
- [Fractional illumination of capped products of balls](HexagonSynthesis/CappedBallIllumination.md).

These are written proofs. The tensor-rank theorems state their spectral-geometry and rectangular-exponent inputs explicitly.
<!-- hexagon-synthesis:end -->


<!-- manin-extension-frontiers:start -->
### Map extension, lifting and integral bilinear systems

- [The dimension cutoff for twistor sections](ManinExtensionFrontiers/TwistorSixManifolds.md).
- [Same integral cohomology, different extension cutoffs](ManinExtensionFrontiers/SameHomologyDifferentExtension.md).
- [Polynomial-time map extension after stabilization](ManinExtensionFrontiers/ProjectiveStabilization.md).
- [An integral local-to-global theorem for bilinear systems](ManinExtensionFrontiers/IntegralBilinearSieve.md).

These written proofs give dimension and source-class cutoffs, a modular decision algorithm, and a local-to-global theorem under a determinantal codimension condition.
<!-- manin-extension-frontiers:end -->


<!-- nil-extension-one-circle:start -->
**Undecidable Nil extension from one marked circle.** One fixed marked circle in a family of hyperbolic Dehn fillings gives a computably enumerable complete extension problem on every arithmetic progression. Every test target with finite first and second homotopy groups admits extension, and finite quantum and group observations cannot distinguish the answers. Written proof with published geometric and cohomological inputs. [Proof and literature](NilDehnFilling/NilExtensionOneCircle.md)
<!-- nil-extension-one-circle:end -->


<!-- stabilized-extension-reductions:start -->
### Reductions to stabilized projective extension

- [Exact reductions from finite-ring equations](StabilizedExtensionReductions/ArithmeticCupRealization.md).
- [Counting primary classes in stabilized extension](StabilizedExtensionReductions/CountingProjectiveExtensions.md).
- [Sharp parameter bounds for binary top obstructions](StabilizedExtensionReductions/ObstructionRank.md).
- [Integer polynomial equations as manifold extension problems](StabilizedExtensionReductions/ManifoldPolynomialCompiler.md).
- [Stabilized projective-bundle sections](StabilizedExtensionReductions/ProjectiveBundleSections.md).
- [The rank-four line-subbundle dimension cutoff](StabilizedExtensionReductions/ClosedRankFourCutoff.md).

These written proofs give witness-preserving reductions from arithmetic and geometric problems, a counting threshold, and sharp parameter bounds.
<!-- stabilized-extension-reductions:end -->


<!-- border-partition-rank-frontiers:start -->
- [Determinant and permanent border rank extensions](BorderPartitionRankFrontiers/GroupedMinors.md). Written proofs give exact grouped-minor and three-slot mixed-discriminant ranks, optimal quartic permanent layouts, exact homogeneous border strength for modular distinctness forms and degree-restricted prime-power determinants, and sharp weighted two-cut and three-cut identity-tensor exponents using Euclidean tensor prices.
  [Permanent layouts](BorderPartitionRankFrontiers/PermanentRigidity.md) · [Distinctness strength](BorderPartitionRankFrontiers/DistinctnessStrength.md) · [Determinant strength](BorderPartitionRankFrontiers/DeterminantStrength.md) · [Restricted crossings](BorderPartitionRankFrontiers/RestrictedCrossings.md)
<!-- border-partition-rank-frontiers:end -->


<!-- all-modulus-hyperbolic-congruence:start -->
**All-modulus congruence of closed hyperbolic three-manifolds.** A written proof derives orientation-preserving isometry from all-modulus weak congruence, using the 2026 profinite rigidity preprints. Twisted Dijkgraaf–Witten invariants recover the oriented completion, and the note proves the exact surgery modulus for each finite gauge theory. [Proofs and scope](HyperbolicCongruence/FunarCongruence.md)
<!-- all-modulus-hyperbolic-congruence:end -->


<!-- p-vs-np-proof-research:start -->
### Local canonization, Boolean quadratic systems, and exact counting

- [Results and conjectures](PvsNPProofResearch/RESULTS.md).
- [Exact locality thresholds for canonization](PvsNPProofResearch/LocalCanonization.md).
- [Affine sections for Boolean quadratic systems](PvsNPProofResearch/QuadraticSections.md).
- [Radical elimination and algebraic refutations](PvsNPProofResearch/RadicalElimination.md).
- [Affine covers of projected quadratic systems](PvsNPProofResearch/AffineCoverEquivalence.md).
- [Transfer to sparse decomposable circuits](PvsNPProofResearch/SparseDeterministicDecomposableTransfer.md).
- [One-query unweighted counting on sparse bipartite graphs](PvsNPProofResearch/UnweightedHighGirthCounting.md).
- [Modular counting on sparse bipartite graphs](PvsNPProofResearch/UnweightedModularHighGirthCounting.md).
- [Compilation across shared-variable boundaries](PvsNPProofResearch/BoundaryWidthCompilation.md).
- [Conjectures for sparse counting and compilation](PvsNPProofResearch/SparseCountingConjectures.md).
- [Lean proofs of the missing-output and path-signature lemmas](PvsNPProofResearch/FormalComponents.md).

The written proofs and formal component lemmas establish restricted algorithmic thresholds and counting reductions. P versus NP remains open.
<!-- p-vs-np-proof-research:end -->


<!-- stationary-quantum-memory-complexity:start -->
- [Decision complexity of stationary quantum memory](QuantumMemoryComplexity/README.md). Written proofs classify output equality, support comparison, Kraus spans, and bounded realization, and determine the minimum CPTP memory for pure-ancilla sources. The clock normalization identity is checked in Lean.
<!-- stationary-quantum-memory-complexity:end -->


<!-- six-row-permanent-exact:start -->
- [The six-row permanent has Segre border rank 32](RankAndBorderRank/SixRowPermanentExact.md). Geometric border rank with one factor per row equals 32 in characteristic zero, in characteristic two, and outside a finite set of odd primes. The written proof includes a reproducible finite-field rank certificate.
<!-- six-row-permanent-exact:end -->


<!-- lens-literature-crossovers:start -->
### Literature crossovers for Lens obstruction repair

These proofs connect exact Lens deletion costs to geometric lifting, decoding, regular zero counts, finite valued constraints, and local coefficient cohomology. Weighted Hopf repair is polynomially equivalent to minimum unsatisfied integer linear equations. Weighted twistor repair is equivalent to minimum unsatisfied quadratic integer equations, and agrees with Hopf repair on 2-connected sources.

Branched simplicial CSS complexes realize binary nearest-codeword cost in a supplied logical coset even at zero syndrome, while ordinary binary syndrome decoding stays polynomial on the same family. Minimum regular-zero counts realize a different exact integer objective, with a sharp two-versus-three face-incidence threshold. Finite abelian coset relations and finite Postnikov face data also admit exact geometric or valued-constraint translations.

The accompanying literature comparison identifies the arXiv and Hexagon sources used in the proofs and separates the objectives they treat. Lean checks the private integer slack identity and the shear identity for local transport.

[Mathematical proofs and Lean certificate](LensLiteratureCrossovers/ObstructionTranslations.lean)
<!-- lens-literature-crossovers:end -->


<!-- lens-group-and-manifold:start -->
### Exact translations for group words, balanced forests, and manifold lifts

Every fixed finite nonabelian group realizes arbitrary weighted finite constraint systems by two-dimensional top-simplex deletion, with one selectable triangle per constraint. A central commutator construction works for finitely generated nonabelian nilpotent groups. For a fixed target with fundamental group $S_3$ and vanishing $\pi_2$, a separate compiler preserves the exact count of relative homotopy classes.

Minimum-support graph syndromes over abelian groups are exactly minimum-cost balanced forests. For pinned twistor lifting on triangulated four-manifolds, dual components give independent quadratic or mod-two tests and an exact minimum deletion formula.

[Lean algebra and written proofs](LensGroupAndManifold/GroupWordInterfaces.lean)
<!-- lens-group-and-manifold:end -->


<!-- observation-geometry-graphs-algebras:start -->
### Geometry of decision, counting, and isomorphism profiles

[Lean proofs of three counting identities](ObservationGeometry/ObservationGeometry.lean). The following complexity results have written proofs. Lean proves the uniform vertex-copy count, multiplicativity under annihilator translations, and a translation-orbit cardinality factor.

<details>
<summary>Graph profiles, characteristic precision for nilpotent algebras, and recovery of tensor isomorphism</summary>

**Finite graphs.** Fix a nonempty finite loopless graph $H$. On each finite simple graph $G$ consider existence, the exact number of homomorphisms to $H$, and the count modulo each prime. There are three possible joint structural outcomes. Polynomial existence and polynomial exact counting imply tractability at every prime. In either exact-hard row, existence can be polynomial or NP-complete, and the modular tractability set is finite. Every finite set of exceptions is realized by a connected graph in each of these two rows. The existence, exact-count, and modular criteria come from [Hell and Nešetřil](https://doi.org/10.1016/0095-8956(90)90132-J), [Dyer and Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf), and [Bulatov and Kazeminia](https://arxiv.org/abs/2106.04086). Counting completeness uses polynomial-time oracle reductions.

For an exact-hard graph, a prime outside the divisors of the automorphism group order admits no modular symmetry reduction and retains the complete branch. For realization take the rigid tree with arms of lengths 1, 2, 3, or a triangle with pendant paths of lengths 0, 1, 2. Both are exact-hard, and without nontrivial symmetry every prime computation takes its complete branch. Replace each vertex by $m$ independent twins with complete joins on the original edges, where $m$ is the product of the prescribed primes. Counts multiply by $m^{|V(G)|}$. The factor is positive for decision, exactly removable for integer counts, zero modulo the selected primes on nonempty probes and invertible modulo every other prime. At an unselected prime, reduction within twin classes leaves the same rigid base with positive multiplicities smaller than the prime, hence an exact-hard reduced target.

**Algebras.** Work over $\mathbb F_3$ with finite-dimensional commutative associative algebras with all triple products zero. Use arbitrary linear multiplicative maps, without a unit condition. Write $u=\dim(X/X^2)$ and $v=\dim\operatorname{Ann}(A)$ for probe $X$ and target $A$. The group of linear maps from $X/X^2$ to the annihilator acts freely by addition on homomorphisms. Multiplication ignores these translations. More precisely, the count is $3^{uv}$ times the number of maps $\alpha:X/X^2\to A/\operatorname{Ann}(A)$ for which the target multiplication after $\operatorname{Sym}^2\alpha$ kills the kernel of source multiplication. This condition forces a unique map on $X^2$, and each compatible $\alpha$ has exactly the displayed number of lifts.

For every fixed $k$, evaluation modulo $3^k$ is polynomial-time in both algebras. Zero objects give one map. For nonzero objects return zero when $uv\ge k$. Otherwise $u,v<k$. Compatibility imposes at most $v u(u+1)/2$ homogeneous quadratic equations on the entries of $\alpha$. Finite Fourier averaging over their coefficients reduces counting to a bounded number of quadratic Gauss sums. Diagonalization over $\mathbb F_3$ evaluates each exactly in polynomial bit complexity. For two nonzero targets, probes with $u\ge k$ give zero on both, and all other probes have dimension at most $(k-1)+k(k-1)/2$ since products of generator pairs span $X^2$. Exhaustively testing these bounded probes gives polynomial-time equality of modular profiles. A one-dimensional zero-product probe distinguishes a zero target from a nonzero target modulo 3.

Exact counting is already $\#\mathrm P$-complete for the fixed two-dimensional target with basis $a,z$ and sole nonzero basis product $a^2=z$. From a graph on $n$ vertices take generators $x_i$ and a different degree-two basis element for each unordered pair including squares, except for edges where the product is zero. Triple products vanish. Assigning $x_i$ to $\lambda_i a+\eta_i z$ requires the nonzero $\lambda_i$ to form an independent set, with all $\eta_i$ free. Thus the count equals $3^n I_G(2)$ for independence polynomial $I_G$. Replacing each vertex by a clique of size $t$ yields evaluations at $2t$. Polynomial interpolation gives $I_G(1)$ and hence hardness by independent-set counting. Guessing and checking one linear-map matrix gives membership. [Provan and Ball](https://doi.org/10.1137/0212053)

**Equality of exact rules.** Group homomorphisms by kernel ideal. The count from $X$ is the sum, over ideals $J$, of injective counts from $X/J$. Induction by dimension recovers the injective counts from the ordinary ones, also modulo any integer. Using both targets as probes proves exact rule equality iff they are isomorphic; every probe needed has dimension at most the larger target. Isomorphism of these algebras is TI-complete over the fixed field. In dimension at most $d$, precision $k=1+d(d-1)/2$ also suffices. If the targets differ, the larger algebra $A$ cannot inject into the other, and its injective self-count is its automorphism order, dividing $|\mathrm{GL}_{\dim A}(3)|$ and nonzero modulo $3^k$. Zero-product targets of dimensions $d$ and $d-1$ agree on all probes modulo $3^{d-1}$, giving a linear lower bound. For graphs the kernel-partition argument gives GI-completeness of exact profile equality. Equality of existence profiles for graphs is mutual homomorphism, an NP-complete test by comparing $K_3$ with the disjoint union of $G$ and $K_3$. [Grochow and Qiao](https://arxiv.org/abs/1907.00309) and [Lovász-type reconstruction](https://arxiv.org/abs/2105.03274).

</details>
<!-- observation-geometry-graphs-algebras:end -->


<!-- tisl-congruence-lifts:start -->
### Special-linear tensor isomorphism through two congruences

A deterministic polynomial-time many-one reduction sends special-linear three-tensor isomorphism over explicitly presented finite fields to ordinary free three-tensor isomorphism over the fixed ring \(\mathbb Z[t]\). Free module arrows enforce two congruences on the same matrices, and the global unit group enforces determinant one at the payload residue. The [written proof](TISLCongruenceLifts/Proof.md) also covers suitably presented finite monogenic commutative rings. The proof includes a Lean-verified polynomial determinant identity. The unrestricted same-field reduction remains open.
<!-- tisl-congruence-lifts:end -->


<!-- pleccative-numbers:start -->
- [Pleccative numbers](PleccativeNumbers/PleccativeNumbers.lean). A three-ray arithmetic containing the real line, with two additive inverses per nonzero number. The proofs classify associativity, the real-compatible sign product, distributivity, and division by a pleccative number.
<!-- pleccative-numbers:end -->


<!-- portfolio-crossover-theorems:start -->
- [Crossover theorems](PortfolioCrossoverTheorems/README.md). The collection includes exact border partition ranks for the permanent and rectangular order-three tensors, exact rank-two arithmetic realization, all-field proof-degree bounds, determinant-constrained pencil counts, stationary entanglement undecidability, robust Bell identities, and arithmetic and topological count theorems.
<!-- portfolio-crossover-theorems:end -->


<!-- product-schedule-complexity:start -->
- [Implementation cutoffs for matrix multiplication](ProductScheduleComplexity/ProductSchedules.md). Requiring zero, one or two outer-product terms to follow a guarded schedule gives graph reachability, NP-completeness and Halting-completeness on fixed two-by-two operands. The note proves the complexity reductions and includes a Lean proof of the coefficient criterion.
<!-- product-schedule-complexity:end -->


<!-- matrix-readout-splitting:start -->
- [Splitting matrix multiplication output coordinates](MatrixReadout/MatrixReadout.lean). The Lean theorem proves that selecting private monomial coefficients gives a right inverse to the output coefficient matrix and splits the live register module.
<!-- matrix-readout-splitting:end -->


<!-- matrix-product-primitive-rows:start -->
- [Primitive multiplication rows](MatrixProductPrimitiveRows/Normalization.md). Integer and rational matrix multiplication programs admit primitive integral affine rows before every paid product at the original product and register budgets. The note proves the program transformation and includes the Lean proof of rational row factorization.
<!-- matrix-product-primitive-rows:end -->


<!-- hexagon-mathematical-crossovers:start -->
- [Newton strata of Fourier–Hadamard matrices](HexagonMathematicalCrossovers/NewtonStrata.md). A moment criterion for the lowest Newton polygon, exact inversion-stratum counts, and exponentially many distinct polygons realized by abelian varieties over the same prime field.
- [Undecidable forecast maximization](HexagonMathematicalCrossovers/Forecast.md). A fixed reversible 1-dependent source with exact finite-order independence has a computable forecast supremum whose strict threshold and finite attainment are computably enumerable complete.
- [Lovász theta of alternating-forms graph powers](HexagonMathematicalCrossovers/AlternatingFormsTheta.md). The optimized ratio and Delsarte bounds agree at every rank distance, with an explicit optimal polynomial. In odd dimension the zero-error bound is attained, and a pair of complementary channels gives an exact one-shot gain of $q$.
- [Illumination of capped cubes](HexagonMathematicalCrossovers/CappedCubeIllumination.md). Exact fractional illumination across the cap range, a covering-array identity and a linear-to-superlinear transition in ordinary illumination.
<!-- hexagon-mathematical-crossovers:end -->


<!-- fixed-slice-tensor-algorithms:start -->
- [Fixed-slice tensor isomorphism and integral pencil algorithms](ConditionalTensorAlgorithms/PROOFS.md). Written proofs of randomized polynomial-time fixed-slice tensor isomorphism at binary-specified extension degree, and deterministic consequences under the total-language equality P = BQP.
<!-- fixed-slice-tensor-algorithms:end -->


<!-- sharp-universal-three-four:start -->
- [Sharp universal incompatibility of three four-outcome quantum measurements](SharpUniversalIncompatibility/SharpUniversalIncompatibility.md). The first exact sum-of-squares level is three. The equality proof characterizes minimizers by a reducing three-fold unbiased summand and shows that dimension eight is minimal.
<!-- sharp-universal-three-four:end -->


<!-- hexagon-crossover-proofs:start -->
- [Additive shattering is eventually binary](HexagonCrossoverProofs/AdditiveVCEventuallyBinary.md). The extremal additive VC dimension of convex translates in dimension $n+1$ equals two for $n\ge32$, answering the absolute-boundedness question.
- [Rational inscription of the polar of the seven-vertex cyclic four-polytope](HexagonCrossoverProofs/RationalCyclicInscription.md). A rational Lorentz factor gives an affirmative answer to Doolittle et al., Question 6.3. Lean checks the integer identities. [Sharp projective field degrees](HexagonCrossoverProofs/InscriptionDegrees.md) gives maximum degrees one, two or four depending on dimension.
- [Subquadratic stopping time for the two-factor binary-polynomial Collatz map](HexagonCrossoverProofs/SubquadraticCollatz.md). A periodic coefficient congruence gives a universal bound of order $n^{3/2}$ for degree $n$.
- [Congruence surgeries](HexagonCrossoverProofs/CongruenceSurgeries.md) and [independent hyperbolic knots](HexagonCrossoverProofs/Concordance.md). The surgery families preserve the marked exponent-bounded quotient and all modular invariants of bounded twist order. The second family remains independent in smooth concordance and in branched-cover homology cobordism.
<!-- hexagon-crossover-proofs:end -->


<!-- fixed-slice-transporter-transfers:start -->
- [Deterministic fixed-slice tensor isomorphism](FixedSliceTransporterTransfers/DETERMINISTIC.md), including binary extension degrees. [Descent and sparse certificates](FixedSliceTransporterTransfers/DESCENT-AND-CERTIFICATES.md), [group and quiver applications](FixedSliceTransporterTransfers/APPLICATIONS.md), [extension and approximation thresholds](FixedSliceTransporterTransfers/THRESHOLDS.md), and [further restricted cases](FixedSliceTransporterTransfers/FURTHER.md).
<!-- fixed-slice-transporter-transfers:end -->


<!-- quantum-memory-observation-horizon:start -->
- [Observation horizons for stationary quantum memory](QuantumMemoryHorizon/README.md). Written proofs give leading constant one for primitive sources and binary irreducible sources, the exact qubit horizon, and quantitative phase discrimination bounds.
<!-- quantum-memory-observation-horizon:end -->


<!-- rank-and-border-rank:start -->
- [Rank and border rank of the balanced permanent](RankAndBorderRank/BalancedPermanent.md). The quartic permanent has balanced partition rank six and geometric border rank five in characteristic different from two. Companion proofs give a six-row Segre border rank lower bound of thirty-one, exact diagonal layouts for compatible cuts, and determinant strength under a column projection rule at prime-power size.
  [Six-row permanent](RankAndBorderRank/SixRowPermanent.md) · [Compatible layouts](RankAndBorderRank/CompatibleCutLayouts.md) · [Prime-power determinants](RankAndBorderRank/DeterminantProjectionStrength.md)
<!-- rank-and-border-rank:end -->


<!-- separable-column-interpolation:start -->
- [Exact complexity cutoffs for eliminating a column in matrix multiplication](SeparableColumnInterpolation/Interpolation.md). With nonnegative integer interpolation factors, zero, one and two scaling passes give polynomial-time, NP-complete and Halting-complete synthesis. The two-pass classification holds even when only one entry of the left operand varies.
<!-- separable-column-interpolation:end -->


<!-- matrix-multiplication-budgets:start -->
- [Standard multiplication and register budgets for matrix multiplication](MatrixMultiplicationBudgets/Budgets.md). Every fixed budget admits a finite test on matrix dimensions. For a length-d dot product in the stated straight-line model, the simultaneous minima are d nonscalar multiplications and min(d,2) temporary registers.
<!-- matrix-multiplication-budgets:end -->


<!-- shortlex-predicate-boundary:start -->
- [Shortlex canonization under local predicates](ShortlexPredicateBoundary/README.md). Written proofs classify all 256 individual ternary Boolean predicates at read two, all finite symmetric libraries at read two, and the binary arity/read boundary. Seven supporting lemmas are checked in Lean.
<!-- shortlex-predicate-boundary:end -->


<!-- uniform-matrix-multiplication-budgets:start -->
- [Input-dependent budgets for matrix multiplication](UniformMatrixMultiplicationBudgets/VariableBudgets.md). Joint nonscalar multiplication and temporary-register budgets are uniformly decidable over a fixed finite field, the reals and the complexes. A separate all-sizes question about a programmed budget already encodes halting for dot products.
<!-- uniform-matrix-multiplication-budgets:end -->


<!-- integral-rational-matrix-budgets:start -->
- [Arithmetic budgets over the integers and rationals](IntegralRationalMatrixBudgets/ArithmeticBudgets.md). Feasible exponents for fixed tensor-power multiplication budgets are ultimately periodic. Pure square-size power budgets are infeasible below the rank exponent and eventually feasible above it. The unrestricted binary-input decision problem is left unresolved.
<!-- integral-rational-matrix-budgets:end -->


<!-- mixed-ternary-read-two-shortlex:start -->
- [Mixed shortlex canonization at read two](MixedTernaryShortlex/README.md). Written proofs give a dichotomy for mixed ternary predicate libraries, including exactly 3,888 minimal hard pairs and 5,760 minimal hard triples. Lean checks the ternary profile census, the obstruction counts and the shared local projection.
<!-- mixed-ternary-read-two-shortlex:end -->


<!-- permanent-all-rows:start -->
- [Powers of two and the row permanent](RankAndBorderRank/PermanentAllRows.md). The seven-row geometric Segre border rank lies between 60 and 64 in characteristics zero and two. For arbitrary size the paper gives an exact power-of-two formula for a class of degenerations with independent row directions and proves a row-grouping inequality. Includes an exact finite-field certificate.
<!-- permanent-all-rows:end -->


<!-- complementary-delta-matroids-shortlex:start -->
- [Complementary delta-matroids and the arbitrary-arity shortlex dichotomy](ComplementaryDeltaMatroids/README.md). Two delta-matroid output fibers are always coverable. Written proofs extend two verified six-dimensional conditions to every arity and complete the read-two shortlex dichotomy.
<!-- complementary-delta-matroids-shortlex:end -->


<!-- permanent-laurent-weights:start -->
- [Laurent weights in permanent degenerations](RankAndBorderRank/ExceptionalWeights.md). Sufficient conditions for the sharp all-size lower bound allow curved rows and arbitrarily large poles. The companion proofs give a determinant test, finite evaluation algebra, explicit polar examples, and integrality at length four for coalescent three-row arcs.
  [Valuation cycles](RankAndBorderRank/ValuationCycles.md) · [Evaluation pairing](RankAndBorderRank/LaurentEvaluationPairing.md) · [Repeated-row moments](RankAndBorderRank/RepeatedRowMoments.md) · [Three rows](RankAndBorderRank/MinimalThreeRows.md)
<!-- permanent-laurent-weights:end -->


<!-- local-exchange-complementary-covers:start -->
- [A local exchange proof for complementary delta-matroid covers](LocalExchangeCoverProof/README.md). A structural bridge proof and symbolic local exchange cases replace a census of six-input predicates. Lean checks the local-to-global argument and the normalized clause contradictions.
<!-- local-exchange-complementary-covers:end -->


<!-- delta-matroid-covers-direct-proof:start -->
- [Direct proof of complementary delta-matroid covers](DirectDeltaMatroidCovers/README.md). Cut synchronization and four structural boundary-exchange cases give a proof for arbitrary arity. The Lean theorem starts from the exchange axioms of the two fibers and proves the component covers and the three-face bridge for both.
<!-- delta-matroid-covers-direct-proof:end -->


<!-- external-permanent-powers:start -->
- [Cactus rank of external permanent powers](RankAndBorderRank/GroupedExterior.md). A multiplicative exterior flattening gives an unconditional base of order at least two to the number of rows divided by its fourth root. The sharp three-row base is four. Companion proofs treat homogeneous punctual reduction, copy gradings, projection algebras, and torus-invariant schemes.
  [Punctual schemes](RankAndBorderRank/PunctualAndProjection.md) · [Copy gradings](RankAndBorderRank/BlockGrading.md) · [Projection algebras](RankAndBorderRank/ProjectionAlgebras.md) · [Invariant schemes](RankAndBorderRank/TorusProjection.md)
<!-- external-permanent-powers:end -->


<!-- matrix-product-hessian-boundary:start -->
- [Multiplication counts and height near the matrix multiplication output count](MatrixProductHessianBoundary/Boundary.md). The note gives a Hessian and determinant lower bound, a height-one region, and decidability for each fixed additive excess above the output count plus the inner dimension minus one. The common-direction lemma has a Lean proof.
<!-- matrix-product-hessian-boundary:end -->


<!-- sharp-four-local-delta-exchange:start -->
- [Sharp distance-four exchange for complementary Boolean fibers](SharpFourLocalExchange/README.md). Lean proves even exchange and three-face reachability in both fibers from exchange through distance four and verifies one four-cube counterexample to both conclusions at distance three.
<!-- sharp-four-local-delta-exchange:end -->


<!-- matrix-product-excess-census:start -->
- [Uniform enumeration at bounded excess in matrix multiplication](MatrixProductExcessCensus/UniformEnumeration.md). A degree-six bound on the number of candidate tuples gives a logarithmic advice bound and forces exponential numerical excess for any many-one encoding of universal halting. The finite-enumeration stopping lemma includes a Lean proof.
<!-- matrix-product-excess-census:end -->


<!-- permanent-torus-reduction:start -->
- [Torus reduction for external permanent powers](RankAndBorderRank/WeightFace.md). Subexponential replacement follows for a low-dimensional weight face or sublinear transverse defects. Explicit apolar schemes close to the Boolean length lose apolarity at every torus-fixed flat orbit limit.
  [Flat limits](RankAndBorderRank/NearBooleanOrbit.md) · [Weight extraction](RankAndBorderRank/WeightExtraction.md) · [Transverse defects](RankAndBorderRank/DiagonalDefects.md) · [Finite diagonal symmetry](RankAndBorderRank/FiniteDiagonalSymmetry.md)
<!-- permanent-torus-reduction:end -->


<!-- matrix-census-onset:start -->
- [First nonempty matrix multiplication census](MatrixCensusOnset/Onset.md). The excess census over the integers or rationals first becomes positive at two. A Lean-checked three-register program gives eight feasible entries. The note also proves restriction lower bounds and periodicity for column-wise budget families.
<!-- matrix-census-onset:end -->


<!-- permanent-weight-face:start -->
- [Weight faces of external permanent powers](RankAndBorderRank/FunctionalSelection.md). Explicit apolar schemes force the full weight face under chart and evaluator changes. A parity construction and grouped support reductions give subexponential replacement under stated hypotheses. Every optimal cactus scheme for a three-row external power is diagonal in each copy.
  [Chart rigidity](RankAndBorderRank/ChartRigidity.md) · [Forced faces](RankAndBorderRank/ForcedWeightFaces.md) · [Parity reduction](RankAndBorderRank/ParityReduction.md) · [Grouped weight faces](RankAndBorderRank/GroupedWeightFaces.md)
<!-- permanent-weight-face:end -->


<!-- matrix-local-census:start -->
- [Local tests for the matrix multiplication census](MatrixLocalCensus/LocalCensus.md). A single computable modulus captures all finite congruence obstructions per table. Testing the real and all rational p-adic completions gives a rational upper count. A Lean lemma proves the finite common-modulus principle.
<!-- matrix-local-census:end -->


<!-- distance-three-component-obstructions:start -->
- [Distance-three exchange obstructions](DistanceThreeObstructions/README.md). Four-face localization for even exchange in arbitrary dimension, and the exact bridge obstruction classes through dimension seven.
<!-- distance-three-component-obstructions:end -->


<!-- matrix-binomial-descent:start -->
- [Local descent for binomial matrix multiplication program identities](MatrixBinomialDescent/Descent.md). Real signs and finitely many prime valuations reconstruct integer or rational coefficients at the given multiplication and register caps for patterns with binomial presentations. Includes a Lean proof of the common-support lemma.
<!-- matrix-binomial-descent:end -->


<!-- permanent-parity-repairs:start -->
- [Parity repairs for external permanent powers](RankAndBorderRank/ParityRepairs.md). Near-Boolean apolar schemes can have maximal parity deficit. Some require exponential auxiliary dimension for multiplicative filters with separate row tags and still admit exact additive repair. Low-degree parity selectors, row-count profiles, and square-zero contractions give sufficient subexponential repair criteria. The unrestricted asymptotic cactus rank remains open.
  [Row-sensitive filters](RankAndBorderRank/RowSensitiveTagObstruction.md) · [Nonlinear filters](RankAndBorderRank/NonlinearTags.md) · [Square-zero contractions](RankAndBorderRank/FrobeniusContractions.md) · [Lean dimension lemma](RankAndBorderRank/TagDimensionProof.md)
<!-- permanent-parity-repairs:end -->


<!-- matrix-trinomial-slice:start -->
- [Three-term coefficient equations in seven-product matrix multiplication](MatrixTrinomialSlice/Trinomial.md). A ten-register pattern has a correctness locus with no binomial definition in its native coefficients. A restricted cubic family passes every local test while the tuple itself has an integer program. Includes Lean proofs of the product identities and the binomial obstruction on the two-parameter section.
<!-- matrix-trinomial-slice:end -->


<!-- unbounded-bridge-obstructions:start -->
- [Unbounded face-minimal three-face bridge obstructions](UnboundedBridgeObstructions/README.md). Paired distance-three exchange permits face-minimal bridge failures in every dimension at least nine.
<!-- unbounded-bridge-obstructions:end -->


<!-- permanent-quadratic-deviations:start -->
- [Quadratic deviations for external permanent powers](RankAndBorderRank/NearBooleanQuadraticDeviations.md). Even inclusion-minimal punctual apolar schemes exponentially close in relative length to the Boolean scheme can force an exponential weighted rank sum for every compatible chart and choice of quadratic deviations. A row-determinant image criterion gives a sufficient repair on additional classes.
  [Exact punctual example](RankAndBorderRank/PunctualQuadraticCounterexample.md) · [Quadratic lift](RankAndBorderRank/QuadraticLifts.md) · [Row determinants](RankAndBorderRank/RowDeterminantContractions.md) · [Lean lemmas](RankAndBorderRank/QuadraticIsolationProof.md)
<!-- permanent-quadratic-deviations:end -->


<!-- matrix-square-budgets:start -->
- [Exact width and product budgets for two-by-two multiplication](MatrixSquareBudgets/Budgets.md). The minimal budget pairs are seven products with three registers and eight products with two. A bound on the split quadrics in an optimal square span gives a rectangular lower bound and an exact first nonempty census of eight over the integers and rationals. Includes the classification-based proof, exact minor calculations, and Lean checks of the finite line count and the integer program.
<!-- matrix-square-budgets:end -->


<!-- matrix-census-three:start -->
- [Ordinary matrix multiplication at excess three](MatrixCensusThree/Census.md). Product lower bounds exclude all inner dimensions above two and all outer dimensions above three on the new layer. A three-register integer program gives forty certified cumulative tuples. Seventeen entries remain undecided.
<!-- matrix-census-three:end -->


<!-- permanent-pivot-free-row-matrices:start -->
- [Pivot-free row matrices for external permanent powers](RankAndBorderRank/RowDeterminantBudgets.md). The original algebra can force an exponential Kronecker-image overhead even at near-Boolean length. On the split-chain schemes the pivot-free image is strictly smaller than the quadratic-deviation sum. Small products of row-difference ideals and matrix-valued peeling give sufficient cheap-replacement criteria. An unrestricted replacement budget is equivalent to the sharp asymptotic Segre cactus bound.
  [Homogeneous obstruction](RankAndBorderRank/GradedPivotFreeObstruction.md) · [Matrix-valued peeling](RankAndBorderRank/MatrixValuedPeeling.md) · [Row agreement](RankAndBorderRank/LocalizedRowAgreement.md) · [Lean lemmas](RankAndBorderRank/RowImageBoundsProof.md)
<!-- permanent-pivot-free-row-matrices:end -->


<!-- bridge-obstruction-minimum-nine:start -->
- [Dimension nine is the first bridge obstruction above seven](BridgeObstructionMinimumNine/README.md). The eight-dimensional exclusion includes the complete length-18 census, a shortest-path bound, and verified clausal certificates.
<!-- bridge-obstruction-minimum-nine:end -->


<!-- nine-face-minimal-lean:start -->
- [Lean proof of the face-minimal nine-coordinate witness](NineFaceMinimalLean/README.md). The Lean theorem checks every proper face. The package also gives a SAT-free geometric proof of the dimension-eight exclusion.
<!-- nine-face-minimal-lean:end -->


<!-- matrix-fourteen:start -->
- [Fourteen products for three-by-two by two-by-three matrix multiplication](MatrixFourteen/Fourteen.md). A linear-space argument on the zero set excludes thirteen products over the reals, and an integer schedule attains fourteen. A cubic rank certificate rules out two-register realizations of the displayed ten-product rectangular decomposition. The excess-three census reduces to one decision up to transposition.
<!-- matrix-fourteen:end -->


<!-- masked-matrix-multiplication-rank:start -->
- [Masked matrix multiplication rank](MaskedMatrixMultiplicationRank/README.md). The 12-point mask BB12 contains no Q7, a cube minus a corner, yet has rank 11 rather than 12, which refutes the conjecture that only Q7 patterns save products. Masked-rank NP-hardness over every field is reduced to one lower bound on an explicit family. Also: rank of linear-support 0/1 tensors is NP-hard over every field and over the integers; in-place division-free matrix-vector multiplication with no extra register is impossible; and a precision-exponent trichotomy. A further test refutes the idea that shrinking the solver budget creates hardness. Written proofs, partly audited.
<!-- masked-matrix-multiplication-rank:end -->


<!-- named-open-problem-transfers:start -->
- [Breakthroughs carried over to named open problems](NamedOpenProblemTransfers/README.md). Rational nonnegative rank is not computable, conditional on Z being Diophantine in Q and on Shitov's universality theorem for nonnegative factorization. For S3 quotients of closed 3-manifold groups, the decision problem is reduced to one question: if S3-free closed 3-manifolds have bounded mod-2 first Betti number, the problem is in P; otherwise, given a constructible family, it is NP-complete. Written proofs, not independently audited.
<!-- named-open-problem-transfers:end -->


<!-- permanent-matched-pair-cuts:start -->
- [Matched pair cuts for the row permanent](RankAndBorderRank/MatchedPairPermanent.md). The geometric Segre border rank is 16 in five rows in every characteristic. Preserving a matching of two-row flattening ranks gives the sharp lower bound in every row count. Unrestricted lower bounds at eight, nine and ten rows are 102, 192 and 376. The geometric arguments are written proofs with Lean lemmas for rank-nullity and integer rounding.
<!-- permanent-matched-pair-cuts:end -->


<!-- permanent-shifted-exterior-ranks:start -->
- [Exterior lower bounds for the row permanent](RankAndBorderRank/PermanentExteriorBounds.md). The unrestricted geometric Segre border rank exceeds 0.5761 times 2^n / n^(1/4) for all sufficiently large row counts in every characteristic. The optimized diagonal exterior construction has this order. Rectangular exterior matrices give lower bounds of 113, 208, 385 at eight, nine and ten rows respectively in characteristics zero and two. The note includes written proofs, the finite certificates and a Lean binomial identity.
<!-- permanent-shifted-exterior-ranks:end -->


<!-- galois-ranks-and-phase-moments:start -->
- [Covers of a four-tensor support](GaloisRanksAndPhaseMoments/TensorCover.lean), [additive-shattering threshold arithmetic](GaloisRanksAndPhaseMoments/ShatteringThreshold.lean), and [Clifford phase-sum identities](GaloisRanksAndPhaseMoments/CliffordSpectrum.lean). The Lean files prove the minimum cover sizes 3 and 4, the arity-17 numerical inequality, and the algebraic square and spectral identities used in the written mathematics.
<!-- galois-ranks-and-phase-moments:end -->


<!-- formal-papers-follow-ons:start -->
- [Informal proofs following Google DeepMind’s Formal Papers](FormalPapersFollowOns/README.md). Includes sharp heat-flow entropy cutoffs, exact Gaussian-hull and grid-nullspace criteria, and stronger quasi-kernel and intersecting-family bounds.
<!-- formal-papers-follow-ons:end -->


<!-- manin-lens-exact-fibers:start -->
- [Exact fibers for Manin and Lens](ManinLensExactFibers/SynchronousLensFibers.md). A fixed affine strip realizes exact effective analytic fibers at a literal synchronous coordinate. Its surjectivity problem is Pi^1_2-complete even for dense visible images. [Sphere extension spaces](ManinLensExactFibers/TwoFourCellClassification.md) have an explicit homotopy classification at each feasible primary class. [Arithmetic transfers](ManinLensExactFibers/OneVariableDenominator.md), [determinantal solvability](ManinLensExactFibers/RankPencils.md), and [smooth hypersurfaces](ManinLensExactFibers/FinitelyGeneratedSmoothing.md) give complementary reductions. The main results have written proofs. The companion Lean files verify the stated supporting lemmas.
<!-- manin-lens-exact-fibers:end -->


<!-- permanent-multiple-exterior-groups:start -->
- [Multiple exterior groups for the row permanent](RankAndBorderRank/PermanentExteriorGroups.md). A disjoint block construction has an exact convolution rank formula. Shared diagonal groups admit a Fourier pairing formula. A rectangular polynomial pencil gives an unconditional binomial rank bound in characteristics zero and two. The unrestricted exponent question remains open.
<!-- permanent-multiple-exterior-groups:end -->


<!-- falling-factorial-mixed-discriminant:start -->
- [Falling-factorial maps and mixed discriminants](FallingFactorialMixedDiscriminant/FallingFactorialMixedDiscriminant.lean). The mixed discriminant scales by the product of two weighted Vandermonde determinants. All mixed discriminants vanish under the map exactly when either list of nodes contains zero or a repeated node. The proofs import [PaperLib at its pinned revision](https://github.com/google-deepmind/formal-papers/tree/642cfe616ff9cac7357068d0bb3f4043ef4a7be6).
<!-- falling-factorial-mixed-discriminant:end -->


<!-- seven-row-permanent-criteria:start -->
- [Lower-bound criteria for the seven-row permanent](RankAndBorderRank/SevenRowPermanentCriteria.md). A six-row tree of projected summand spans of dimension at most 22 forces geometric Segre border rank 64 in the restricted degeneration class in characteristics zero and two. An integral cluster of five marked terms gives another sufficient condition. The unrestricted equality remains open.
<!-- seven-row-permanent-criteria:end -->


<!-- manin-lens-frontiers:start -->
<!-- manin-lens-frontiers -->
### Manin and Lens decision and realization theorems

These written proofs give eight results for bilinear equations, sphere-map extension, Lens observations, and rational points.

- [Bilinear images and class-two group equations](ManinLensFrontiers/RankTwoSingleEquations.md). Two integral bilinear outputs are decidable with given coordinate congruences. This gives decidability of one word equation when the commutator subgroup has free rank at most two. [Unconstrained image proof](ManinLensFrontiers/TwoCoordinateImage.md)
- [Finite manifold cutoff](ManinLensFrontiers/SharpSphereManifoldCutoff.md). Extension to the two-sphere on closed smooth manifold pairs is decidable through dimension four and c.e.-complete on one fixed simply connected five-manifold.
- [Cyclic-cover extension](ManinLensFrontiers/CyclicCoverSphereExtension.md). On one fixed infinite cyclic cover of a closed five-manifold, two-sphere extension is analytic-complete even though every compact window extends.
- [Affine integer strips](ManinLensFrontiers/AffineStripNormalForm.md). Uniform feasibility with finite marks and a sharp effective F-sigma bound on periodic affine observations.
- [Recurrent cube fibers](ManinLensFrontiers/RecurrentCubeFibers.md). Exact closed-relation witnesses under recurrent observation in one fixed rational piecewise-affine cube homeomorphism and in one fixed smooth conservative cube diffeomorphism.
- [Bounded Lens observations](ManinLensFrontiers/BoundedLensLanguages.md). The exact languages are effective countable unions of finite-state safety languages, with coanalytic-complete universality under a density promise.
- [Families smooth at every rational parameter](ManinLensFrontiers/EveryRationalParameter.md). Arbitrary existential rational point patterns with étale–Brauer–Manin points and one conjugacy orbit of nodal parameters.
- [Prescribed bounded-degree points](ManinLensFrontiers/BoundedDegreePoints.md). Exact point sets over all number fields of bounded degree, with points over all completions.
<!-- /manin-lens-frontiers -->
<!-- manin-lens-frontiers:end -->


<!-- manin-lens-exact-realizations:start -->
### Eight Manin and Lens decision and realization theorems

- [Universal R-equivalence](ManinLensExactRealizations/UniversalREquivalence.md). One smooth projective variety over the rationals realizes every computably enumerable equivalence relation, with local equivalence at every place for all marked pairs. The arithmetic universality uses the cited existential definition of the integers in the rationals.
- [Rank-three bilinear pencils](ManinLensExactRealizations/SemiPrimitiveRankThreePencils.md). Integral image membership with input congruences is decidable for every semi-primitive rank-three pencil with at least four essential outputs. The [primitive orientations](ManinLensExactRealizations/PrimitiveRankThreePencils.md) include all quotients of the four-dimensional exterior product.
- [Mixed odd-sphere manifold extension](ManinLensExactRealizations/MixedWedgeManifoldCutoff.md). For odd sphere dimensions \(3\le p\le q\), the sharp closed-manifold cutoff is \(p+q+1\), with one fixed simply connected source in the hard dimension.
- [Exact finite étale descent data](ManinLensExactRealizations/PrescribedEtaleDescent.md). Arbitrary finite torsor-fiber lists and simultaneous preservation of twist and subgroup-quotient points over fields of bounded degree.
- [Generic rank at most two](ManinLensExactRealizations/BoundedRankTwoPencils.md). Uniform integral image membership with input cosets and unrestricted dimensions of the arguments and output.
- [Conditional recurrence probabilities and category](ManinLensExactRealizations/ConditionalRecurrenceProbabilities.md). Exact classification on literal witness sections of one conservative cube diffeomorphism. [Connected real witness cubes](ManinLensExactRealizations/RealCubeRecurrence.md) provide a companion realization.
- [Single-mark sphere degree spectra](ManinLensExactRealizations/SingleMarkedSphereSpectra.md). Arbitrary computably enumerable squarefree upsets together with all nonsquarefree degrees on one closed smooth five-manifold with one sphere tube marked.
- [Scalar binary strips](ManinLensExactRealizations/ScalarBinaryStrip.md). Complete exact observation classification and sharp alphabet and timing thresholds for aperiodicity.

The headline arguments are written proofs. Companion Lean files give the stated discrete and algebraic identities.
<!-- manin-lens-exact-realizations:end -->


<!-- seven-row-permanent-simultaneous-poles:start -->
- [Simultaneous poles for the seven-row permanent](RankAndBorderRank/SevenRowSimultaneousPoles.md). Five marked summands admit pole-depth and common-factor tests that exclude some length-63 degenerations. With three shared grouped factors the exclusion handles arbitrary orders and arbitrary cancellations. The unrestricted equality remains open.
<!-- seven-row-permanent-simultaneous-poles:end -->


<!-- paperlib-crossover-theorems:start -->
- [PaperLib crossover theorems](PaperLibCrossovers/PaperLibCrossovers.lean) collects 100 Lean theorems. The results include a coefficient-perturbation bound for Taylor polynomials evaluated at the amplitude of a cubic normal form, a dyadic decomposition of a Slepian–Bangs information entry, and a signed-permanent formula for the change of oriented four-dimensional volume under a Kasteleyn-signed matrix. The proofs were checked with Lean 4.33.0, [Mathlib at its pinned revision](https://github.com/leanprover-community/mathlib4/tree/db584cd6d46c92f209a44c0f1c829460d327499d), and the imported files from [PaperLib at its pinned source revision](https://github.com/google-deepmind/formal-papers/tree/642cfe616ff9cac7357068d0bb3f4043ef4a7be6).
<!-- paperlib-crossover-theorems:end -->


<!-- manin-lens-sharp-thresholds:start -->
### Manin and Lens exact realizations and sharp thresholds

- [Universal incidence on one rational curve](ManinLensSharpThresholds/UniversalCurveIncidence.md). One fixed smooth projective variety for each arity at least three realizes every computably enumerable relation by an embedded rational curve of fixed degree, using the cited rational integrality theorem. All marked tuples admit such curves locally.
- [Commuting automorphism reachability](ManinLensSharpThresholds/CommutingRankThreshold.md). Rank-one nilpotent displacements give decidability. Rank two gives a fixed hard action on an abelian variety whose projected orbit passes every finite congruence test on the marked targets.
- [One solid torus marked in a hyperbolic source](ManinLensSharpThresholds/SingleSolidTorusNilSpectra.md). Central winding spectra for extension into a Nil circle bundle, with a sharp surface and three-manifold cutoff.
- [Even-sphere manifold cutoff](ManinLensSharpThresholds/EvenSphereManifoldCutoff.md). Extension to the actual even sphere of dimension d is decidable through source dimension 2d, and c.e.-complete on a fixed closed (d−1)-connected source in dimension 2d+1.
- [Planar area-preserving recurrence](ManinLensSharpThresholds/PlanarConservativeFibers.md). One rational piecewise-affine square map realizes exact effective G-delta recurrence sections on two literal Cantor axes. Dimension two is minimal.
- [Small-kernel exterior quotients](ManinLensSharpThresholds/SmallKernelExteriorDecidability.md). Integral lifting with input congruences is decidable in arbitrary dimension when the kernel dimension is at most three. The five-dimensional nonzero curve-fiber case with kernel dimension four includes elliptic quintics.
- [One-register analytic fibers](ManinLensSharpThresholds/ScalarAnalyticFibers.md). One scalar and one unbounded affine load suffice for exact analytic fibers on a fixed-width computably coded binary carrier.
- [Pfaffian localization spectra](ManinLensSharpThresholds/PfaffianLocalizationSpectra.md). An exact unit-class test yields arbitrary finite monotone conditions on which prime progressions are inverted, and a fixed-pencil undecidability result.

The eight headline proofs are written. The companion Lean files verify the stated algebraic and arithmetic identities.
<!-- manin-lens-sharp-thresholds:end -->


<!-- universal-manin-r-equivalence:start -->
### Universal Manin R-equivalence

- [Unconditional universality over number fields](UniversalManinREquivalence/UnconditionalUniversalREquivalence.md). For any two distinct odd primes, one fixed smooth projective canonically polarized variety realizes every computably enumerable equivalence relation over all number fields with degrees coprime to their product. The shortest global rational chains have no computable bound in the marked indices. Four projective lines suffice at every completion, and the marked elliptic curve has zero pushforward on degree-zero Chow groups over every extension.
- [Stable maps and étale Brauer–Manin](UniversalManinREquivalence/UniversalRChains.md). The Bhargava–Burungale arithmetic input gives universality on the rational points of one fixed degree-four two-point evaluation family. All marked evaluation fibres in degrees at least four have étale Brauer–Manin adelic points and zero-cycles of degree one. A counter-machine version gives unconditional universality for the existence of a rational stable map in some degree.
- [Isolated Albanese fibre](UniversalManinREquivalence/ExactAlbaneseEnvelope.md). A general projective realization theorem places the graph inside the unique positive-dimensional fibre of the Albanese map of a smooth canonically polarized resolution. The target can have one singularity and the resolution can have free abelian complex fundamental group.
- [Direct conics](UniversalManinREquivalence/DirectConicGraphDistance.md), [witness heights](UniversalManinREquivalence/ChainMetricAndWitnessHeight.md), and [adelic neighborhoods](UniversalManinREquivalence/DenseInseparableREquivalence.md). Exact graph distance on one marked elliptic curve, a single class with eventually dominating four-line witness height, and universal effectively inseparable classes in every marked adelic neighborhood.

The headline results are written proofs.
<!-- universal-manin-r-equivalence:end -->


<!-- absolute-rational-chains:start -->
### Rational chains and two questions on birational localisation

[Birational localisation](AbsoluteRationalChains/DecisionConsequences.md). For Kahn and Sujatha's Question 8.8(1) every Hom set is a singleton over every field. For Question 8.8(2), in characteristic zero the Hom sets for arbitrary smooth varieties are rational maps with graph proper over the source, modulo projective-line families satisfying the same condition. Equality of point representatives in one such Hom set is undecidable.

[Absolute rational-chain reachability](AbsoluteRationalChains/AbsoluteRationalChains.md). On one smooth projective canonically polarized variety over the rationals, the same rational marks realize universal computably enumerable equivalence over every characteristic-zero extension. Shortest chain lengths on the vertices equal subgroup word distances. Every marked pair is connected modulo every good prime. The construction also gives an infinite-diameter Manin R-equivalence class that cannot be covered by finitely many images of special varieties in Manin's sense.

These are written mathematical proofs.
<!-- absolute-rational-chains:end -->


<!-- arithmetic-from-rational-chains:start -->
### Arithmetic from a single rational-chain class

[Proofs and constructions](ArithmeticFromRationalChains/ArithmeticFromRationalChains.md). One Manin class on a fixed geometrically simply connected smooth projective variety interprets integer multiplication over every characteristic-zero extension. Naming that class gives the exact degree of true first-order arithmetic over the complex numbers and of full standard second-order arithmetic over the reals. The variety deforms smoothly to hyperbolic fibres. A single map realises every finitely generated recursively presentable group on an orbit after birational localisation, while its pushforward kills all integral degree-zero cycles on the source over every extension. The associated point symbols distinguish circle stabilization from projective-line stabilization over the complex numbers.

The headline results have written proofs. Five auxiliary identities are formalised in Lean.
<!-- arithmetic-from-rational-chains:end -->


<!-- eight-manin-class-theorems:start -->
### Eight theorems on a single Manin class

[Theorems and proofs](EightManinClassTheorems/EightManinClassTheorems.md). One rational-chain class yields a complete coanalytic common theory over characteristic-zero fields, exact degrees for local-field theories and finite quantifier fragments, and a smooth family realizing every computably enumerable set. The proofs distinguish the complex and real quantifier hierarchies and give a fixed motivic diagram, a complete analytic real-closure test and every sufficiently large finite cyclic ring in good reduction under conic chains.

The eight results have written proofs. Three auxiliary integer identities were checked in Lean.
<!-- eight-manin-class-theorems:end -->


<!-- countable-channel-inversion:start -->
- [Exact inversion of a uniformly mixing countable Markov channel](CountableChannelInversion/CountableChannelInversion.md). A single computable channel realizes probability laws on tree branches as entire inverse fibres. Includes a Lean proof of the conserved-flow criterion.
<!-- countable-channel-inversion:end -->


<!-- rational-point-dimension-and-local-fields:start -->
- [A dimension bound for rational-point decisions over number fields](RationalPointDecision/NormGuard.md), [Hasse failures in a fixed smooth family](RationalPointDecision/LocalHasse.md), and [decidability fragments over Laurent series](RationalPointDecision/Laurent.md). [Lean proofs of auxiliary algebraic and selection lemmas](RationalPointDecision/AlgebraicLemmas.md).
<!-- rational-point-dimension-and-local-fields:end -->


<!-- weighted-degrees-and-decision:start -->
- [The optimal generalized Halperin conjecture](WeightedDegreesAndDecision/OptimalGeneralizedHalperin.md), with a sharp bound for weighted Artinian algebras in characteristic zero. [Laurent-series valuation sets](WeightedDegreesAndDecision/LaurentValuations.md), [exact interval reachability](WeightedDegreesAndDecision/IntervalReachability.md), and [a conditional number-field result assuming abc](WeightedDegreesAndDecision/ConditionalNumberFields.md). [Formal auxiliary lemmas](WeightedDegreesAndDecision/FormalLemmas.md).
<!-- weighted-degrees-and-decision:end -->


<!-- elliptic-marker-ranks:start -->
- [Ranks of quadratic twists of the elliptic marker](EllipticMarkerRanks/Twists.md), including rank three over the rationals and rank 24 over an explicit multiquadratic field. [Rank from marked rational chains](EllipticMarkerRanks/Manin.md), [a Fourier sign criterion](EllipticMarkerRanks/Geometry.md), [Fermat cubic rank certificates](EllipticMarkerRanks/Selmer.md), and [verification code](EllipticMarkerRanks/Verification.md).
<!-- elliptic-marker-ranks:end -->


<!-- rank-four-cyclotomic-towers:start -->
- [A first-layer test for rank stability in cyclotomic towers](RankFourCyclotomicTowers/Tower.md), applied to a rank-four elliptic curve over the rationals at five ordinary primes. [Complex zero counts](RankFourCyclotomicTowers/Complex4.md), [Fourier interpolation](RankFourCyclotomicTowers/Fourier4.md), [Selmer groups](RankFourCyclotomicTowers/Arithmetic4.md), [marked rational chains](RankFourCyclotomicTowers/Lens4.md), and [reproducible certificates](RankFourCyclotomicTowers/Verification.md). The order of the complex central zero remains two or four.
<!-- rank-four-cyclotomic-towers:end -->


<!-- relative-modular-periods:start -->
- [Mordell–Weil rank as a relative modular period dimension](RelativeModularPeriods/RelativePeriods.md) for every rational elliptic curve, with [division fibres and arithmetic surfaces](RelativeModularPeriods/DivisionAndDivisors.md) and [a determination theorem for translated logarithmic cusp periods](RelativeModularPeriods/LogarithmicPeriods.md). These are written proofs; equality with the central analytic rank remains open in general.
<!-- relative-modular-periods:end -->


<!-- endpoints-and-mellin-moments:start -->
- [Endpoint periods, Hecke heights and central Mellin moments](EndpointMellinMoments/EndpointMoments.md), with an exact endpoint integration formula, a degeneracy-map criterion, and [a two-dilation description of moment vanishing](EndpointMellinMoments/TwoDilations.md). These written proofs apply in arbitrary rank. The implication from Mordell–Weil rank to exact complex central order remains open.
<!-- endpoints-and-mellin-moments:end -->


<!-- bsd-literature-review:start -->
- [BSD literature review and Manin/Lens crosswalk](BSDLiteratureReview/README.md). The report covers the known rank and leading-term theorems, recent preprints and their evidence status, and the comparison with endpoint periods, finite-field chain counts, and Mellin moments.
<!-- bsd-literature-review:end -->


<!-- selmer-division-fibres:start -->
- [Selmer division fibres and the complex rank problem](SelmerDivisionFibres/README.md). The notes give a Frobenius law for finite Selmer witnesses, a stable-map realization of Selmer lifting tests, cyclotomic results, and exact Mellin orders for modular degeneracy pullbacks. The general complex BSD rank equality remains open.
<!-- selmer-division-fibres:end -->


<!-- selmer-relative-l-functions:start -->
- [Complex relative L-functions of Selmer division fibres](SelmerRelativeLFunctions/README.md). Orders in a tower of punctured Selmer evaluations recover arithmetic rank, and local Frobenius values realize the primary Cassels–Tate lifting tests. The primitive complex BSD rank statement remains open.
<!-- selmer-relative-l-functions:end -->


<!-- exact-quantum-ceilings-classical-certificates:start -->
- [Exact quantum ceilings and hard classical certificates](BellProofDegree/README.md). Explicit 4-regular qubit Bell expanders and a sharp degree threshold for Max-Cut SDP exactness, with transfers to Schmidt-rank-four games, GHZ, dimension-eight contextuality and prescribed girth. Written proofs and a Lean parity lemma.
<!-- exact-quantum-ceilings-classical-certificates:end -->


<!-- strength-rank-asymptotic-separations:start -->
- [Strength, border partition rank and asymptotic subrank](StrengthRankFallout/README.md). Exponential equations for cubic strength, exact higher-degree separations and regularized ranks, finite additive suspension, and Chern obstructions for geometric borders. Written proofs and a Lean cut-capacity lemma.
<!-- strength-rank-asymptotic-separations:end -->


<!-- ring-tensor-refinements:start -->
- [Three-tensor universality refinements](RingTensorFallout/README.md). Exact undecidability thresholds for matrix pencils, cyclic Frobenius tensors in the symplectic nullcone, local-to-global arithmetic and exact transporter schemes.
<!-- ring-tensor-refinements:end -->


<!-- local-data-and-global-structure:start -->
- Four written proofs on local observations and global structure. [Binary shifts with computable local laws and undecidable point spectrum](LocalDataAndGlobalStructure/SymbolicPointSpectrum.md), [spherical geodesic and focal heat integrals](LocalDataAndGlobalStructure/SphericalHeatIntegrals.md), [local stationary trajectories and global spin mixing](LocalDataAndGlobalStructure/ParitySpinMixing.md), and [sharp joint lifting arity of finite covers](LocalDataAndGlobalStructure/JointLiftingArity.md).
<!-- local-data-and-global-structure:end -->


<!-- december-arxiv-proofs:start -->
- [Deterministic ordered matrix congruence](DecemberArxivProofs/MatrixCongruence.md) over odd finite fields and Galois rings, with a sharp bound on the first accepting extension degree.
- [Exact Weisfeiler–Leman transfer](DecemberArxivProofs/CliqueWLTransfer.md) for every clique intersection rule, with an application to approximating the dimension of individual invariants.
- [High-girth circuit separation](DecemberArxivProofs/HighGirthCompilation.md) for monotone width-two formulas, with signed independent-set polynomial projections.
- [Tetrahedron circuit exponents](DecemberArxivProofs/TetrahedronCircuits.md), with matching-based exact formulas, a weighted complete-graph rank–circuit gap and a stronger unit-weight upper bound.
<!-- december-arxiv-proofs:end -->


<!-- december-arxiv-lean:start -->
- Lean proofs of the [congruence identities](DecemberArxivLean/CongruenceIdentities.lean), [signed path transfers](DecemberArxivLean/HighGirthCompilation.lean), and [tetrahedron identities and numerical bounds](DecemberArxivLean/TetrahedronCertificate.lean).
<!-- december-arxiv-lean:end -->


<!-- top30-crossover-theorems:start -->
- [Top-30 crossover theorems](Top30CrossoverTheorems/README.md). Twenty-one crossovers between thirty results in this repository. The rank-c stable bundle question is c.e.-complete on one fixed complex, and a (7,5) complex already decides sums of three cubes. Any poly-time canonical form for hard read-two libraries is equivalent to P=NP. Channel equivalence has no Borel canonical form, and identifiability from one output is Π¹₁-complete. Simultaneous unitary similarity of rational tuples is C=L-complete. Uniqueness of integral rank-3 completion is co-c.e.-complete for a fixed pattern, and lex-first completion over F_q is FP^NP-complete. Max-cut Putinar certificates on the box need degree Ω(|V|). Written proofs, self-checked, not independently audited.
<!-- top30-crossover-theorems:end -->


<!-- frontier-theorems-second-round:start -->
- Four written proofs. [Sharp VC dimension of dense random graphs](FrontierTheoremsSecondRound/DenseGraphVCDimension.md), [Gaussian optimization of the square antiprism](FrontierTheoremsSecondRound/GaussianAntiprism.md), [Galois actions on independence roots](FrontierTheoremsSecondRound/IndependenceGaloisActions.md), and [spanning tree retention and overlap](FrontierTheoremsSecondRound/SpanningTreeRetention.md).
<!-- frontier-theorems-second-round:end -->


<!-- immersion-cutoff-fallout:start -->
- [Projective immersion cutoffs and arithmetic of normal lifts](ImmersionCutoffFallout/README.md). Sharp odd-codimension thresholds for variable projective maps, fixed-boundary Euclidean hardness, and local-to-global theorems for normal bundles.
<!-- immersion-cutoff-fallout:end -->


<!-- frontier-open-questions-i:start -->
- [Frontier open questions I](FrontierOpenQuestionsI/README.md). Greenfeld–Tao Question 1.11 answered with a decidable criterion for periodic integer tilings. Calkin–Wilf problem CW2 answered, with exact maxima for bounded ℓ-ary partitions, and two of Coons's questions answered no. Also partial answers on Cantorvals from geometric subsequences and on Rupert polar duality. Written proofs, not independently audited.
<!-- frontier-open-questions-i:end -->


<!-- frontier-theorems-third-round:start -->
- Four written proofs. [Deterministic rules on free-group Bernoulli shifts](FrontierTheoremsThirdRound/FreeGroupForwardRules.md), [positive Brownian images](FrontierTheoremsThirdRound/PositiveBrownianImages.md), [sharp Sinkhorn spectral rates and prefactors](FrontierTheoremsThirdRound/SinkhornSpectralContraction.md), and [the genus of integral persistence diagrams](FrontierTheoremsThirdRound/IntegralPersistenceGenus.md).
<!-- frontier-theorems-third-round:end -->


<!-- transporter-counting-fallout:start -->
- [Determinant transporter counting and its complexity boundaries](TransporterCountingFallout/README.md). Deterministic equivalence with integer factoring over general finite commutative rings, marked-vertex counting hardness, derived isomorphism counts and exact congruence lifts.
<!-- transporter-counting-fallout:end -->


<!-- december-arxiv-round-three:start -->
- [Rational integers as unit sums](DecemberArxivRoundThree/RationalIntegersAsUnitSums.md) gives a finite weighted-trace decomposition for every number field and leading asymptotics for cyclic fields of prime degree.
- [Exact-label delta-matroid intersection](DecemberArxivRoundThree/ExactLabelDeltaMatroidIntersection.md) gives deterministic subexponential bit time, including witness recovery over fixed-characteristic finite fields and over number fields, with the stated arithmetic circuit lower bound as input.
- [Planar stiffness recovery](DecemberArxivRoundThree/PlanarStiffnessRecovery.md) classifies all positive-definite fibers of a complete quasi-pressure sheet and gives sharp pointwise inverse stability for the Hausdorff distance.
- [Robust traceability codes](DecemberArxivRoundThree/RobustTraceabilityCodes.md) gives the exact large-alphabet exponent with substitutions, erasures, and a prescribed margin, with exact sizes in the stated short-length regimes.
<!-- december-arxiv-round-three:end -->


<!-- december-unit-sum-lean:start -->
- [Lean proof of normal closure fixing a covered orbit](DecemberUnitSumLean/UnitSumOrbit.lean), the group-action step in the unit-sum decomposition.
<!-- december-unit-sum-lean:end -->


<!-- hexagon-crossover-theorems-iii:start -->
### Gaussian mixtures, fair allocation, zeta zeros, and polar volumes

- [Gaussian mixture identifiability through the fourth moment](./HexagonCrossoverTheoremsIII/FourthMomentGaussianMixtures.md). The cubic and quartic recover generic heteroscedastic parameters in the stated range, including the equality case in the appendix. The paper includes exact realization lengths and a two-component test.
- [Strong EFX for abundant types](./HexagonCrossoverTheoremsIII/AbundantTypesEFX.md). Every fixed nonnegative additive profile has a complete strong EFX allocation at all sufficiently large type stocks, with a second theorem for a common cheapest type.
- [The parameter scale for quadratic-power zeta zeros](./HexagonCrossoverTheoremsIII/QuadraticZetaTransition.md). The circle property holds on an explicit neighborhood in every degree. A rescaled positive-real-root transition gives a unique threshold constant and the locations of the emerging pair.
- [Sharp projected polar volumes for isotropic slices](./HexagonCrossoverTheoremsIII/SlicedContactPolars.md). The exact normalized volume maximum is obtained at every vertical variance. A separate sufficient condition handles exceptional slices and gives the rank-four benchmark.
<!-- hexagon-crossover-theorems-iii:end -->


<!-- factoring-transporter-refinements:start -->
- [Factoring with finite transporter and orbit counts](FactoringTransporterRefinements/README.md). Sublogarithmic rank bounds, certified precision, one-loop reductions under a promise, and constructive local decomposition from one selected orbit count.
<!-- factoring-transporter-refinements:end -->


<!-- crossover-sharpenings:start -->
- [Sharpenings of five crossover theorems](CrossoverSharpenings/README.md). A fixed simply connected complex with (b_c,b_2c)=(6,4) decides sums of three cubes, which is optimal for the compiler used. Read-two canonical forms in time O(N^{d-1}) give P=NP, with a relativization barrier. Degrees of unique priors are cofinal in the hyperarithmetic degrees. "Exactly m integral rank-3 completions" is co-c.e.-complete on a fixed pattern. An exact identity transfers Boolean SoS degree to box Putinar certificates for max-cut, and adjacency forms with two adjacent neutral vertices need degree at least c eps^{-1/4}. Written proofs, self-checked, not independently audited.
<!-- crossover-sharpenings:end -->


<!-- halperin-incompatibility-contact-stars:start -->
- [Crossovers of the Halperin, incompatibility and contact-star theorems](HalperinIncompatibilityContactStars/README.md). For a TNCZ fibration with a positively elliptic fibre in the optimal Halperin range, the first-relation degree satisfies rho(E) >= min(rho(B), rho(F)), which gives decidable map extension below that degree. Deciding exact optimal incompatibility of three four-outcome POVMs is in P and C=L-hard. Families with every triple optimal do not exist below dimension 8, and in dimension 8 they hold between 4 and 21 members. On two-contact-star configurations every nonnegative function is one square, of degree exactly rho = r+s-2n+1. Written proofs, self-checked, not independently audited.
<!-- halperin-incompatibility-contact-stars:end -->


<!-- near-miss-resolutions:start -->
- [Resolutions of four crossover near-misses](NearMissResolutions/README.md). Hidden (filtered, sequential) CHSH nonlocality of a fixed primitive stationary source is c.e.-complete. Border strength of det_n is at least (1-o(1))n^0.475 for all n and at least 3 for n >= 3; the Chow criterion is void for composite n. Read-two canonization iff P=NP extends to every hard library with a constant-free EQ_3 gadget, including NAE_k. Lex-first rank-2 completion over every F_q is FP^NP-complete, which makes rank 2 a sharp threshold. Written proofs, self-checked, not independently audited.
<!-- near-miss-resolutions:end -->


<!-- strength-partition-rank-crossovers:start -->
- [Strength, partition rank and characteristic two](StrengthPartitionRankCrossovers/README.md). For the injective cubic E_{3,m}, strength, border strength, partition rank and border partition rank all equal m (m-1 when m=2 in k, and 3 in characteristic 2). For E_{d,m} there is a strength dichotomy by characteristic. Replacing the determinant by the permanent in the strength-vs-partition-rank families closes every gap outside characteristic 2 (relative to Xie's codimension theorem). Every integral tensor congruent to the six-row permanent mod 2, including the six-slot determinant tensor, has Segre border rank at least 32. Written proofs, self-checked, not independently audited.
<!-- strength-partition-rank-crossovers:end -->


<!-- fixed-padding-canonization:start -->
- [A logspace canonical form for a four-generator word congruence](FixedPaddingCanonization/Proof.md). A direct normalization of marked words gives a canonical representative in a fixed residually finite monoid.
<!-- fixed-padding-canonization:end -->


<!-- canonization-extensions:start -->
[From complete invariants to canonical forms](CanonizationExtensions/Main.md) proves the unrestricted collapse, bounded-ambiguity and total-search variants, hardness with grammar-compressed output, and a sharp randomized agreement threshold. The [two-generator companion](CanonizationExtensions/TwoGeneratorMonoids.md) proves the nilpotent realization and exponential finite-quotient bounds.
<!-- canonization-extensions:end -->


<!-- weighted-artinian-extensions:start -->
- [Weighted Artinian rigidity and its extensions](WeightedArtinianExtensions/Results.md). An improved negative-derivation bound for level algebras, exact plane classifications, and applications to rational fibrations, tensor isomorphisms and automorphism counts over finite local rings.
<!-- weighted-artinian-extensions:end -->


<!-- one-value-pairing-extensions:start -->
**Extensions of the one-value pairing trichotomy.** For multilinear forms of arity three or more the polynomial phase disappears and the split cube is already computably enumerable complete. Polynomial rings over finite fields keep the full trichotomy by a retraction of Nagao's amalgam, finite rings and residue labels lose the undecidable phase, and class groups turn rank one into a divisor-class problem. Sphere-graph extension problems, curves on surfaces and intersection forms inherit the rank thresholds. Informal written proofs, self-checked, for review. [Proofs and scope](OneValuePairingExtensions/README.md)
<!-- one-value-pairing-extensions:end -->


<!-- torus-trace-jet-identity:start -->
### Second-order squared traces

The [Lean proof](./TorusCapsAndSquaredTraces/TorusTraceJets.lean) shows that one determinant-one squared trace records any finite sum of products over a commutative ring with a cube-zero parameter.
<!-- torus-trace-jet-identity:end -->


<!-- four-polygon-torus-placements:start -->
### Four polygon caps, squared traces and integer tilings

- [Mixed torus placements](./TorusCapsAndSquaredTraces/FourTorusCaps.md). A written corollary of the knot-bar manuscript gives binomial(m+3,3) independent framed, oriented surface classes with exactly m opposite torus pairs in each specified sphere.
- [Integral squared traces](./TorusCapsAndSquaredTraces/SquaredTraces.md). Word equalities, semiprime counts and shattering by trace tests.
- [Recovery of trace triples](./TorusCapsAndSquaredTraces/TraceRecovery.md). Sharp inverse exponents from four squared-word readings.
- [Sums of active axis traces](./TorusCapsAndSquaredTraces/AxisTraceSums.md). Integral sums are precisely unions of full prime orbits with multiplicities.
- [Tiling obstructions and loop surgery](./TorusCapsAndSquaredTraces/TilingSurgery.md). A finite character test for bounded planar integer tilings when the kernel has no torsion zero.
<!-- four-polygon-torus-placements:end -->


<!-- meridian-parking-least-action:start -->
### Weighted integral parking configurations

[Lean proof](./FusionCollisionsAndCurvature/ParkingScript.lean) that an effective representative above a parking configuration has a coordinatewise nonnegative firing script.
<!-- meridian-parking-least-action:end -->


<!-- clipped-log-marginal-residual:start -->
### Marginal error of clipped log scaling

[A Lean proof](./ProductTensorsAndMonopoleCounts/ClippedMarginals.lean) bounds the total marginal error by `2 (exp ε − 1)` for residual ε under normalization and bounded oscillation.
<!-- clipped-log-marginal-residual:end -->


<!-- manin-lens-crossovers:start -->
[Manin/Lens crossovers](ManinCrossovers/README.md) gives logarithmic good-prime chain distances, exact Berkovich and calibrated costs, undecidable kernel positivity despite a uniform spectral gap, directed algebraic computation, and exact motivic transport.
<!-- manin-lens-crossovers:end -->


<!-- nonsplit-cube-pairings:start -->
**Nonsplit 2×2×2 forms with one prescribed value per hyperedge.** For the dual-number and quadratic-field cubes, a squaring gadget forces witnesses of exponential bit length, so the problem is decidable exactly when a computable witness bound exists. Decidable and NP-complete instance classes, a decidable reciprocal linear arithmetic, an exact criterion for undecidability over the dual numbers, and elimination of units in real quadratic cubes. The dual-number type is settled in [DualNumberBinaryFeasibility](DualNumberBinaryFeasibility/DualCube.md) (computably enumerable complete, given the Bhargava–Burungale theorem). Informal written proofs, self-checked, for review. [Proofs and scope](NonsplitCubePairings/README.md)
<!-- nonsplit-cube-pairings:end -->


<!-- manin-nonsplit-synthesis:start -->
[Manin/Lens nonsplit cube extensions](ManinNonsplitSynthesis/README.md) gives exact quadratic torus evaluator schemes, an eighth-division Hasse obstruction, finite reciprocal arithmetic bounds, merged quadratic decision procedures, and real quadratic unit complexity and CRT counts.
<!-- manin-nonsplit-synthesis:end -->


<!-- manin-reverse-mathematics:start -->
[Reverse mathematics of Manin/Lens witnesses](ManinReverseMathematics/README.md) gives exact strengths for finite-witness graphs, conic choices, Whitehead extensions, fractional transport, stationary observation and transfinite checkpoint fibres.
<!-- manin-reverse-mathematics:end -->


<!-- convex-fibre-lean-lemmas:start -->
### Two lemmas for inverse fibres

Lean verifies [unique bounded slacks](./UniversalConvexFibres/CutSlack.lean) for an arbitrary family of normalized inequalities and [recovery of an isolated discrepancy](./UniversalConvexFibres/ProbeRecovery.lean) from two equal summable readings.
<!-- convex-fibre-lean-lemmas:end -->


<!-- manin-reverse-mathematics-ii:start -->
[Manin/Lens fibres and dual certificates](ManinReverseMathematicsII/README.md) gives reverse-mathematical proofs for simultaneous lifts, finite catalogues, positive and atomless stationary laws, open games, and sparse matching and separator duality.
<!-- manin-reverse-mathematics-ii:end -->


<!-- dual-number-binary-gates-lean:start -->
### Arithmetic lemmas for dual-number triples

Lean proofs establish [the nonzero denominator criterion](./DualNumberBinaryFeasibility/DenominatorGuard.lean), [divisibility, squaring and multiplication identities](./DualNumberBinaryFeasibility/ReciprocalGates.lean), and [simultaneous two-degree denominator clearing](./DualNumberBinaryFeasibility/CommonScale.lean).
<!-- dual-number-binary-gates-lean:end -->


<!-- dual-number-binary-feasibility:start -->
### Binary dual-number trilinear feasibility

[A written proof](./DualNumberBinaryFeasibility/DualCube.md) reduces rational polynomial feasibility to integral dual-number triples on tripartite hypergraphs of maximum degree 15 using only labels 0 and 1 and no prescribed vertex values. Together with the Bhargava–Burungale Diophantine definition of the integers in the rationals and DPRM, this gives computably enumerable completeness.
<!-- dual-number-binary-feasibility:end -->


<!-- dual-number-cube-hidden-layer:start -->
**The dual-number cube: hidden determinant layer and an elliptic-curve barrier.** A decision procedure for one prescribed value per hyperedge of the dual-number 2×2×2 form would compute Mordell–Weil ranks of all elliptic curves over Q with full rational 2-torsion, and so decide the congruent number problem. Also: a rigid determinant layer giving thick split-form relations, the full ring product on free vertices, a two-way normal form, and an exact visibility criterion for undecidability. The decision problem itself is settled in [DualNumberBinaryFeasibility](DualNumberBinaryFeasibility/DualCube.md): it is computably enumerable complete, given the Bhargava–Burungale theorem. Informal written proofs, self-checked, for review. [Proofs and scope](DualNumberCubeHiddenLayer/README.md)
<!-- dual-number-cube-hidden-layer:end -->


<!-- manin-reverse-mathematics-iii:start -->
[Manin extension, games, rays and stationary laws](ManinReverseMathematicsIII/README.md) gives exact reverse-mathematical calibrations with a fixed Whitehead pair, time-only policies, degree-two marked stable maps and perfect-kernel mass.
<!-- manin-reverse-mathematics-iii:end -->


<!-- binary-kummer-register-lemmas:start -->
### Binary Kummer register lemmas

Lean proves that [binary and ternary walks force genuine division](./BinaryKummerDivision/CoprimeRadixWalks.lean), that [shortest digit witnesses correspond to division points](./BinaryKummerDivision/ShortestDivisionFibre.lean), and the [clock, digit and orbit-degree lemmas](./BinaryKummerDivision/DigitsAndOrbitDegree.lean).
<!-- binary-kummer-register-lemmas:end -->


<!-- entropic-spectrum-lean:start -->
### Supporting lemmas for entropic transport spectra

Lean verifies the [tree path energy and cut jump inequalities](./EntropicTransportSpectrum/TreeAndCut.lean), together with [uniqueness of balanced shifts and a circulant gap identity](./EntropicTransportSpectrum/BalancedRates.lean).
<!-- entropic-spectrum-lean:end -->


<!-- dual-number-cube-crux:start -->
**The dual-number cube in slope coordinates: the visibility crux.** Hidden vertices are rationals, frames are Farey edges, and undecidability would follow from producing 1/D(θ) from θ. That gadget is neither found nor excluded. Proved: the existential theory of (Q; +, squares) reduces to unit-fraction equations with affine links alone; eight sufficient forms of the crux; an exact prime-scaling criterion; impossibility of the gadget for pendant-chain and path-tree instances; a conditional reduction from Hilbert's tenth problem over Q via Büchi's problem. The decision problem itself is settled in [DualNumberBinaryFeasibility](DualNumberBinaryFeasibility/DualCube.md): it is computably enumerable complete, given the Bhargava–Burungale theorem. Informal written proofs, self-checked, for review. [Proofs and scope](DualNumberCubeCrux/README.md)
<!-- dual-number-cube-crux:end -->


<!-- manin-ray-deletion-sequel:start -->
[Rational-curve paths and single-simplex-critical extensions](ManinRayDeletionSequel/README.md) realizes infinite rational ray witnesses as sphere-extension degree spaces on a fixed pair with every single four-simplex deletion fillable. Includes exact chain distances, finite ray certificates and observation laws.
<!-- manin-ray-deletion-sequel:end -->


<!-- manin-ray-rank-sequel:start -->
[Intrinsic Manin ray observations](ManinRayRankSequel/README.md) recovers the universal ray observer from the first two ordinary rational-chain distance relations. The companion proofs give bounded-field stability, Cantor-Bendixson rank tests and exact deletion degrees.
<!-- manin-ray-rank-sequel:end -->


<!-- manin-unified-intrinsic-ray:start -->
[Intrinsic rational rays and critical rank tests](ManinUnifiedRay/README.md) realizes the same intrinsic ray observer over every characteristic-zero field, with exact derivative witnesses and uniform single-simplex fillings on a fixed pair.
<!-- manin-unified-intrinsic-ray:end -->


<!-- manin-all-fields-audit:start -->
[All-fields Manin rays and exact single-deletion tests](ManinAllFieldsAudit/README.md) gives exact derivative and puncture information for the same boundary map, computes relative homotopy classes, and identifies the minimum-degree stable-map fibres.
<!-- manin-all-fields-audit:end -->


<!-- manin-wave-5-lean-theorems:start -->
### Manin R-equivalence Wave 5 Lean theorems

- [ArchimedeanDescent](ManinWave5Lean/ArchimedeanDescent.lean) proves the relation between full and modified finite descent.
- [CubicPointCount](ManinWave5Lean/CubicPointCount.lean) proves the uniform point count for $y^2=x^3+d$ when $p\equiv2\pmod 3$.
- [PairLocality](ManinWave5Lean/PairLocality.lean) proves the separation and gluing of marked induced neighborhoods.
- [SlantedBoundary](ManinWave5Lean/SlantedBoundary.lean) proves the absence of triple intersections of the slanted coding boundaries.
- [ToddCorrection](ManinWave5Lean/ToddCorrection.lean) proves the surface and elliptic-curve Todd coefficients under the stated cup-product relations.
- [CycleJacobian](ManinWave5Lean/CycleJacobian.lean) proves the full cyclic divisor-class classification and gonality two.
<!-- manin-wave-5-lean-theorems:end -->


<!-- manin-marked-rays:start -->
[Intrinsic Manin rays and marked evaluation fibres](ManinMarkedRays/README.md) gives the exact base-field criterion, the marked minimum-degree fibre scheme, and multiple-deletion formulas. It corrects the full finite-stage audit bound in ManinAllFieldsAudit and proves sharp extraction through the first limit stage and its finite successors.
<!-- manin-marked-rays:end -->


<!-- dual-number-cube-decoupling:start -->
**Dual-number cube: decoupling theorems.** For the cube n_x n_y b_z + n_x n_z b_y + n_y n_z b_x, the ε-part of every vertex is either a bounded multiple of its scalar part or freely shiftable, so slope registers interact with scalar parts only through finitely many lattice cosets and can be removed; two earlier sufficiency criteria for undecidability are thereby vacuous. Visibility through a frame is equivalent in its strong form to coprime multiplication and to addition of register values, and none of these is definable from unit-fraction equations, affine links, Selling relations, squares and isolated frames (decoupling at infinity). Minimal dependent sets of at most four hyperedges are classified. The decision problem itself is settled in [DualNumberBinaryFeasibility](DualNumberBinaryFeasibility/DualCube.md): it is computably enumerable complete, given the Bhargava–Burungale theorem. Informal written proofs, self-checked, for review. [Proofs and scope](DualNumberCubeDecoupling/README.md)
<!-- dual-number-cube-decoupling:end -->


<!-- exact-post-paper-manin-lean:start -->
### Exact post-paper Manin and Lens theorems

- [TwistTrace](ManinPostPaperExact/TwistTrace.lean) proves the exact finite-field quadratic twist trace.
- [MixedJacobi](ManinPostPaperExact/MixedJacobi.lean) proves the mixed Jacobi identity and its cubic cancellation.
- [PunctureHeight](ManinPostPaperExact/PunctureHeight.lean) proves the exact puncture-monitor height and an optimal constant stream.
- [VariationalPressure](ManinPostPaperExact/VariationalPressure.lean) proves compact variational coherence and the zero-temperature pressure limit.
- [TorusCrossings](ManinWave5Lean/TorusCrossings.lean) proves the exact torus boundary-pair counts.
- [ParabolicCrossings](ManinWave5Lean/ParabolicCrossings.lean) proves the exact count of distinct crossings for the irrational parabolic arrangement.
<!-- exact-post-paper-manin-lean:end -->


<!-- manin-four-problems:start -->
[Four questions on subgroup products, nilmanifold loops and perfect kernels](ManinFourProblems/README.md) gives written proofs and two Lean-checked supporting lemmas.
<!-- manin-four-problems:end -->


<!-- multilinear-pairing-classification:start -->
**One prescribed value per hyperedge: every multilinear form.** The rank trichotomy for integral pairings extends to all arities. Join two slots when some filling of the others leaves a bilinear form of rank at least two; the form factors over the connected components. In arity at least three a nonzero form is NP-complete if every component has at most two slots and rank at most two, and otherwise as hard as deciding rational zeros of polynomials, hence computably enumerable complete by Bhargava–Burungale. In particular every nondegenerate integral 2×2×2 cube, over any quadratic ring, is in the last class, which settles the quadratic-field cubes. Informal written proofs, self-checked, for review. [Proofs and scope](MultilinearPairingClassification/README.md)
<!-- multilinear-pairing-classification:end -->


<!-- lens-equation-and-successor:start -->
**The lens equation and plus one: undecidable until you measure something.** Over positive integers, systems of 1/x + 1/y = 1/z and y = x + 1 are as hard as deciding rational zeros of polynomials, hence undecidable by Bhargava–Burungale. Yet a connected system becomes decidable once the value of any one variable is given, and neither order, addition, multiplication, divisibility nor coprimality is first-order definable from the two relations. The full first-order theory has degree exactly that of the halting problem. Faces: crossed ladders, spectacle lenses, balanced bridge circuits, and a sangaku of kissing circles with whole-number radii. Informal written proofs, self-checked, for review. [Proofs and scope](LensEquationAndSuccessor/README.md)
<!-- lens-equation-and-successor:end -->


<!-- simultaneous-surgery-and-tangles:start -->
**Simultaneous surgery on parallel circles, and tangle equations.** Choose one slope for each of N parallel circles in S² × S¹ so that listed sublinks surger to S³ and others to manifolds with infinite first homology. With sublinks of at most two components this is NP-complete, and with only S³ tests on pairs it is exactly 3-colourability. Allowing three components in the infinite-homology tests makes it as hard as deciding rational zeros of polynomials, hence computably enumerable complete by Bhargava–Burungale. Asking only for rational homology spheres stays in NP at every size. The same holds for systems of equations in unknown rational tangles. Informal written proofs, self-checked, for review. [Proofs and scope](SimultaneousSurgeryAndTangles/README.md)
<!-- simultaneous-surgery-and-tangles:end -->


<!-- dual-number-cube-base-change:start -->
**The dual-number cube over polynomial rings and fields.** One fixed hypergraph with one varying integer label is undecidable over k[t] for every field k of characteristic zero, with the same answer for all k, the complex numbers included. This is unconditional. Over infinite fields of every characteristic the cube is equivalent to polynomial solvability in the field, and over F_q[t] with q odd it is undecidable. So the condition "not algebraic over a finite field", which is exact for intrinsic Manin rays, is not the border for the cube in either direction. Characteristic two over k[t] remains open. Informal written proofs, self-checked, for review. [Proofs and scope](DualNumberCubeBaseChange/README.md)
<!-- dual-number-cube-base-change:end -->


<!-- manin-cm-and-symbolic-lean:start -->
### CM trace and symbolic complexity theorems

- [OrdinaryTrace](ManinPostPaperExact/OrdinaryTrace.lean) proves the ordinary-prime reduction of both signed point counts to cubic Jacobi sums.
- [InertTrace](ManinPostPaperExact/InertTrace.lean) proves the exact point count on the elliptic curve at inert good primes.
- [EisensteinJacobi](ManinPostPaperExact/EisensteinJacobi.lean) proves primary Eisenstein coordinates, norm, and uniqueness up to conjugation.
- [SignedCMTrace](ManinPostPaperExact/SignedCMTrace.lean) proves the signed CM trace and norm formula for both elliptic curves at ordinary good primes.
- [FourierInfrastructure](ManinWave5Lean/FourierInfrastructure.lean) proves geometric-series and van der Corput estimates.
- [UniformQuadraticWeyl](ManinWave5Lean/UniformQuadraticWeyl.lean) proves uniform irrational quadratic Weyl cancellation.
- [ParabolicFourierSeparation](ManinWave5Lean/ParabolicFourierSeparation.lean) proves the Fourier score criterion for separating words.
- [ParabolicOffDiagonal](ManinWave5Lean/ParabolicOffDiagonal.lean) proves uniform cancellation of off-diagonal frequencies.
- [ParabolicApproximation](ManinWave5Lean/ParabolicApproximation.lean) proves word separation from a fixed finite trigonometric approximation.
- [CrossingWords](ManinWave5Lean/CrossingWords.lean) proves the injection from simple crossings in a rectangle to coding words.
- [TranslateAverage](ManinWave5Lean/TranslateAverage.lean) proves the translated-rectangle averaging and cubic counting bounds.
- [ContinuousSampling](ManinWave5Lean/ContinuousSampling.lean) proves uniform sampling of continuous observables along parabolic phases.
<!-- manin-cm-and-symbolic-lean:end -->


<!-- integral-pairing-and-witnesses:start -->
- [Integral pairings](IntegralPairingAndWitnesses/IntegralPairing.lean), [integral witnesses](IntegralPairingAndWitnesses/IntegralWitness.lean), and [reduced quaternion words](IntegralPairingAndWitnesses/QuaternionWord.lean). Five Lean lemmas cover determinant normalization, arithmetic incidence identities, finite witness persistence, a quadric over the integers, and nonvanishing modulo five.
<!-- integral-pairing-and-witnesses:end -->


<!-- manin-nilpotent-free-loops:start -->
[Three abelian factors and the persistence of free loops on nilmanifolds](ManinNilpotentFreeLoops/README.md) gives sharp ordinary homotopy widths and universal relative vanishing tests on the same marked classes, with two Lean-checked supporting lemmas.
<!-- manin-nilpotent-free-loops:end -->


<!-- manin-circle-deletion:start -->
[Circle release, simplex deletion and ranks on marked free loops](ManinCircleDeletion/README.md) identifies simplex punctures with saturated torus directions and gives sharp release widths and integral and all-fields rank formulas.
<!-- manin-circle-deletion:end -->


<!-- manin-parabolic-cubic-factor-complexity:start -->
### Cubic factor complexity for parabolic Manin coding

[SymbolicCubicComplexity](ManinWave5Lean/SymbolicCubicComplexity.lean) proves that for every irrational angle the two-coordinate half-open coding of the parabolic skew shift has factor complexity bounded above and below by positive multiples of n³ for all positive lengths. The upper bound is 37 n³. The lower bound follows from [uniform Fourier separation](ManinWave5Lean/SymbolicSeparation.lean), [density of the normalized forward orbit](ManinWave5Lean/ParabolicOrbitDensity.lean), and [the exact crossing count averaged over translated rectangles](ManinWave5Lean/ActualWordAverage.lean).

The Fourier argument computes the first coefficient of the square wave and constructs a finite trigonometric polynomial with a continuous pointwise error envelope of Haar average at most 0.08. The word-count argument covers the finite language of the two-sided shift closure.
<!-- manin-parabolic-cubic-factor-complexity:end -->


<!-- surgery-trichotomy:start -->
**A trichotomy for simultaneous surgery.** Choose one slope for each of N parallel circles in S² × S¹ so that listed sublinks surger to S³ and others to manifolds with infinite first homology. With S³ tests on single circles the problem is in P. With S³ tests on two or more circles, of any size, and infinite-homology tests on at most two, it is NP-complete, because every solution rounds to one with slopes in the integers and infinity. With infinite-homology tests on three circles it is computably enumerable complete, using Bhargava–Burungale. If only integral homology spheres are asked for, no such rounding exists: large tests force every rational slope exactly up to a common sign, and force doubly exponential denominators. Informal written proofs, self-checked, for review. [Proofs and scope](SurgeryTrichotomy/README.md)
<!-- surgery-trichotomy:end -->


<!-- invariant-subspaces-manin-lens:start -->
[Invariant subspaces, Manin equations, and the Complexity Lens](InvariantSubspacesManinLens/README.md) gives universal power compressions and their exact arithmetic moment fibres, Pi2-complete transitivity on effective Cantor families of quasinilpotent operators, integral nilpotent models of the Lens retraction problem, and finite flat invariant-flag limits. Written proofs with two supporting Lean lemmas.
<!-- invariant-subspaces-manin-lens:end -->


<!-- elliptic-curve-crossovers-formal:start -->
- [Elliptic coordinate tomography](EllipticCurveCrossovers/EllipticKummerPortfolio.lean) gives a sharp multiset recovery threshold in Lean and a written closed-immersion theorem for symmetric powers. Lean also checks the [rational cubic fibers](EllipticCurveCrossovers/EllipticProjectiveEnvelope.lean), [integral secant presentation](EllipticCurveCrossovers/EllipticGeometryPortfolio.lean) and [scalar rigidity of transverse eigenlines](EllipticCurveCrossovers/EllipticTorsionPortfolio.lean).
<!-- elliptic-curve-crossovers-formal:end -->


<!-- elliptic-curve-crossovers-papers:start -->
- [Prescribed rational points on covers of projective space](EllipticCurveCrossovers/RationalPointCovers.md). The cover degree and real sheets are prescribed, and the cubic construction preserves each rational point. Companion theorems classify [transverse cyclic isogeny configurations](EllipticCurveCrossovers/TransverseIsogenies.md) and give the [integral presentation of elliptic point groups from incomplete secants](EllipticCurveCrossovers/SecantPresentation.md).
<!-- elliptic-curve-crossovers-papers:end -->


<!-- manin-bilinear-manuscript:start -->
- [Manin's bilinear conjecture and the decidability of map extension](ManinBilinearManuscript/Manuscript.md). Written proofs of the bilinear undecidability theorem, the exact unknown-pair threshold for scalar forms of sufficiently large rank, and the rational-cohomology cutoff for map extension.
<!-- manin-bilinear-manuscript:end -->


<!-- bqp-decision-consequences:start -->
- [Consequences of P = BQP](BQPDecisionConsequences/README.md). Conditional proofs for tensor isomorphism, separating invariants, compact matrix groups and finite-field extensions, with a survey of the thirty ranked proof families.
<!-- bqp-decision-consequences:end -->


<!-- tensor-determinant-crossover:start -->
### Determinant transport for structured tensors

[Rank divisors](TensorDeterminantCrossover/RankDivisorDeterminants.md), [incidence characters](TensorDeterminantCrossover/CharacterFraming.md), and [transpose cancellation](TensorDeterminantCrossover/ChargeNeutralization.md) give same-field reductions from prescribed-determinant comparisons to ordinary tensor isomorphism on the stated structural families. [Truncated multiplication tensors](TensorDeterminantCrossover/MomentTransport.md), including [extra square-zero directions](TensorDeterminantCrossover/MomentSquareZeroExtension.md), admit a polynomial-time determinant decision algorithm over explicit finite fields.
<!-- tensor-determinant-crossover:end -->


<!-- lens-tensor-determinant-phases:start -->
### Determinant phases of tensor isomorphism

[Determinant projections](LensTensorDeterminantPhases/DeterminantPhaseDiagram.md) give an exact criterion for gluing partial transporter observations. [Character gluing](LensTensorDeterminantPhases/CharacterGluing.md) combines distinct primary observations in a raw tensor family. [Extension-degree spectra](LensTensorDeterminantPhases/ArithmeticSlices.md) describe arithmetic transfer between finite fields. [Specialization and padding](LensTensorDeterminantPhases/AlgebraicSlices.md) classify degeneration between the stated multiplication tensors and give an NP-complete transition problem between tractable endpoint families.
<!-- lens-tensor-determinant-phases:end -->


<!-- finite-math-extension-lean-20261204:start -->
- [The eleven-flip pancake cutoff](FiniteMathExtensionLean20261204/DirectedPancakeEleven.lean) checks the bounded four-pancake search that supports the short-cycle classification. [Sink subtraction observations](FiniteMathExtensionLean20261204/SinkSubtractionObservation.lean) formalizes the first positive zero and exact initial agreement under specified move additions.
<!-- finite-math-extension-lean-20261204:end -->


<!-- finite-math-extensions-20261204:start -->
- [Residue counts for finite abelian translation orbits](FiniteMathExtensions20261204/AbelianNecklaces.md) classifies the alphabets for which the weight-and-residue counts agree with the corresponding stabilizer-restricted orbit counts. [Finite circle rotation quotients](FiniteMathExtensions20261204/CyclicMappingQuotients.md) gives the ordinary and homotopy quotients in each winding and connects character-weighted symmetry counts to ternary words.
- [Relative mapping spaces into triangle-free graphs](FiniteMathExtensions20261204/RelativeMappingSpaces.md) classifies the components of finite-poset mapping spaces and proves their cubical universal covers are CAT(0).
- [Prescribed determinants for diagram isomorphisms](FiniteMathExtensions20261204/DeterminantTransporters.md) gives a deterministic test of binary-specified finite-field extension degrees and computes the least degree when the number of determinant constraints is fixed.
- [Simultaneous monomial orbits](FiniteMathExtensions20261204/SimultaneousMonomialOrbits.md) and [marked abelian symmetries](FiniteMathExtensions20261204/MarkedAbelianSymmetries.md) extend polynomial-on-residue-class counting to simultaneous natural-basis products and abelian automorphism markings.
- [Subtraction sequence identification](FiniteMathExtensions20261204/SubtractionSequenceIdentification.md) classifies rulesets with the same nimber sequence, proves sharp observation horizons, and extends wall–sink duality to nonadditive rulesets.
- [Short directed pancake cycles](FiniteMathExtensions20261204/ShortCycleSpectrum.md) determines all directed cycle lengths below twice the color modulus. [Odd cycles of bounded deficit](FiniteMathExtensions20261204/OddCyclesBoundedDeficit.md) constructs odd cycles missing a fixed number of vertices as the number of pancakes grows.
<!-- finite-math-extensions-20261204:end -->


<!-- finite-math-symmetry-lean-20261204:start -->
- [Sink observation inverse](FiniteMathSymmetryLean20261204/DenseSinkObservation.lean) formalizes the wall–sink outcome translation, the first zero run, and the rule constraints determined by the finite full-nimber prefix.
<!-- finite-math-symmetry-lean-20261204:end -->


<!-- finite-math-symmetries-20261204:start -->
- [Full automorphism distributions](FiniteMathSymmetries20261204/MarkedFiniteSymmetryPORC.md) proves polynomial-on-residue-class counts for arbitrary finite automorphism markings, unlabelled subgroups, and the full automorphism type with its permutation action.
- [Determinant-constrained transporters](FiniteMathSymmetries20261204/CountingDeterminantTransporters.md) gives exact compressed counts over binary-specified extensions, geometric component groups, and witness construction over presented fields for a fixed number of constraints.
- [Equivariant mapping quotients](FiniteMathSymmetries20261204/EquivariantMappingQuotients.md) computes affine torus and fixed-set models, including the full dihedral actions on finite-circle winding spaces. [Prime-alphabet necklaces](FiniteMathSymmetries20261204/OddPrimeNecklaceCorrection.md) determines the sign of the weight-and-residue correction for odd finite abelian groups.
- [Hamiltonian cycles after one deletion](FiniteMathSymmetries20261204/HamiltonianAfterOneDeletion.md) gives a spanning cycle after deleting one vertex of an undirected generalized pancake graph. [Four-sided cycle lengths](FiniteMathSymmetries20261204/FourSidedCycleSpectrum.md) gives the complete undirected cycle spectrum for at least three pancakes.
- [Subtraction observation horizons](FiniteMathSymmetries20261204/DenseSinkObservation.md) proves sharp full-nimber and binary horizons for arbitrary block counts. [Canonical inverse rules](FiniteMathSymmetries20261204/CanonicalSinkRules.md) treats arbitrary ultimately periodic sink inputs. [Nim reserves](FiniteMathSymmetries20261204/NimReserveOnBinaryGames.md) gives the exact values for games with binary ordinary nimbers.
<!-- finite-math-symmetries-20261204:end -->


<!-- bilinear-arithmetic-and-topology:start -->
### Bilinear arithmetic, map extension and free group actions

- [Fraction-field transfer and Hilbert's tenth problem](BilinearArithmeticAndTopology/Arithmetic.md).
- [Undecidable sphere extension through every proper localization](BilinearArithmeticAndTopology/LocalGlobal.md).
- [Every-prime extension at a finite dimensional cutoff](BilinearArithmeticAndTopology/FiniteCutoffLocalization.md).
- [Classification and recognition of free finite-group actions](BilinearArithmeticAndTopology/Actions.md).
- [The one-product versus two-product threshold](BilinearArithmeticAndTopology/SparseQuadraticSystems.md).
- [Lean proofs of the bilinear gate identities](BilinearArithmeticAndTopology/SparseQuadraticGates.md).

The written proofs give a uniform fraction-field reduction, extension families that pass every nontrivial localization, classification and hardness theorems for free actions, and explicit restrictions on undecidable quadratic systems. Lean verifies the four algebraic gate identities.
<!-- bilinear-arithmetic-and-topology:end -->


<!-- local-canonization-and-conjectures:start -->
### Local canonization and seven complexity conjectures

- [Results on local canonization and seven conjectures](LocalCanonizationAndConjectures/RESULTS.md).
- [Canonization with one ternary predicate](LocalCanonizationAndConjectures/SinglePredicateCanonization.md).
- [Quasipolynomial canonization](LocalCanonizationAndConjectures/QuasipolynomialCanonization.md).
- [Rank four and the graph of three independent AND gates](LocalCanonizationAndConjectures/RankFourAndGraphs.md).
- [Length-preserving universality](LocalCanonizationAndConjectures/LengthPreservingUniversality.md).
- [Diameter-two representative lists](LocalCanonizationAndConjectures/LocalListIntersection.md).
- [Witnesses from a constant affine flat](LocalCanonizationAndConjectures/SharpRankWitness.md).
- [Rank of independent AND graphs under auxiliary elimination](LocalCanonizationAndConjectures/IndependentAndRank.md).
- [Recovering a hidden quadratic core](LocalCanonizationAndConjectures/HiddenQuadraticCore.md).
- [The sharp two-output threshold](LocalCanonizationAndConjectures/ExactTwoOutputThreshold.md).
- [The sharp nondegenerate three-output cutoff](LocalCanonizationAndConjectures/NondegenerateThreeOutputThreshold.md).
- [Quadratic-size sparse counting](LocalCanonizationAndConjectures/QuadraticSparseCounting.md).
- [Treewidth lower bounds with internal negations](LocalCanonizationAndConjectures/StructuredNegationTreewidth.md).
- [Exact threshold comparison near a block product](LocalCanonizationAndConjectures/ThresholdBlockProduct.md).
- [Lean proofs of local and Fibonacci identities](LocalCanonizationAndConjectures/FormalComponents.md).

The written proofs and formal component lemmas establish local canonization thresholds, quadratic core recovery, and sparse counting reductions. P versus NP remains open.
<!-- local-canonization-and-conjectures:end -->


<!-- planar-canonization-and-and-rank:start -->
### Planar ternary canonization and independent AND rank

- [Planar canonization and six conjectures](PlanarCanonizationAndAndRank/RESULTS.md).
- [One-table planar canonization equivalent to P versus NP](PlanarCanonizationAndAndRank/PlanarOneTableCanonization.md).
- [Planar single-NAE canonization and shortlex complexity](PlanarCanonizationAndAndRank/PlanarSingleNAE.md).
- [Surface and cofacial canonization algorithms](PlanarCanonizationAndAndRank/SurfaceNAECanonization.md).
- [Canonization for every symmetric ternary table](PlanarCanonizationAndAndRank/SymmetricPlanarCanonization.md).
- [Planar NAE canonization with unary pins](PlanarCanonizationAndAndRank/PlanarCanonizationWithPins.md).
- [AND compression rank and a fourth gate](PlanarCanonizationAndAndRank/AndRankFourGatesAndCompression.md).
- [Local rank capacity near minimum support](PlanarCanonizationAndAndRank/LocalBlockRankAtNearMinimalSupport.md).
- [AND rank from tight support cuts](PlanarCanonizationAndAndRank/TightSupportCutRank.md).
- [Improved universal affine-section bound](PlanarCanonizationAndAndRank/AffineSectionUpperBound.md).
- [Witnesses at the sharp rank with a low-rank linear part](PlanarCanonizationAndAndRank/SharpRankLowLinearPart.md).
- [Polarity-specific boundary compilation](PlanarCanonizationAndAndRank/PolarityBoundaryCompilation.md).
- [A near-linear randomized one-query parity reduction](PlanarCanonizationAndAndRank/NearLinearParityReduction.md).
- [Thresholds after long even subdivisions](PlanarCanonizationAndAndRank/LongSubdivisionThreshold.md).
- [Lean proofs of local planar and AND identities](PlanarCanonizationAndAndRank/FormalComponents.md).

The written proofs and formal components establish planar canonization thresholds, quadratic rank results, and sparse counting reductions. P versus NP remains open.
<!-- planar-canonization-and-and-rank:end -->


<!-- ternary-tables-and-ordinary-rank:start -->
### Ternary-table canonization, counting, and ordinary AND rank

- [Classification of ternary canonization and ordinary rank results](TernaryTablesAndOrdinaryRank/RESULTS.md).
- [All 256 tables on planar read-two graphs](TernaryTablesAndOrdinaryRank/TernaryCanonizationClassification.md).
- [The two additional hard orbits without planarity](TernaryTablesAndOrdinaryRank/NonplanarTernaryOrbits.md).
- [The two complement-invariant shortlex classes](TernaryTablesAndOrdinaryRank/ShortlexTwoComplementClasses.md).
- [Exact and approximate counting for the one-row table](TernaryTablesAndOrdinaryRank/PlanarOneRowFiberCounting.md).
- [Planar fiber counting and sampling via cut coefficients](TernaryTablesAndOrdinaryRank/ComplementInvariantExactCounting.md).
- [Singleton slices and the effective density rank bound](TernaryTablesAndOrdinaryRank/FibreDivisibilityAndRank.md).
- [Compatibility rank and quadratic vanishing spaces](TernaryTablesAndOrdinaryRank/HighRankCompatibilityAndRank.md).
- [Ordinary rank near minimum support](TernaryTablesAndOrdinaryRank/AndFiberDivisibility.md).
- [Lean proofs of counting and truth table components](TernaryTablesAndOrdinaryRank/FormalComponents.md).

The written proofs and formal components classify ternary canonization and establish exact fiber-counting and ordinary-rank results. P versus NP and the unrestricted ordinary-rank conjecture remain open.
<!-- ternary-tables-and-ordinary-rank:end -->


<!-- one-row-canonization-and-rank-six:start -->
### One-row canonization and ordinary AND rank

- [One-row algorithms and ordinary AND rank](OneRowCanonizationAndRankSix/RESULTS.md).
- [Exact algorithms with a reference face cover](OneRowCanonizationAndRankSix/OneRowCofacialAlgorithms.md).
- [Ordinary rank from compatibility pivots and low-rank slices](OneRowCanonizationAndRankSix/PartialPivotCapacity.md).
- [Compatibility rank patterns and the full support-four exclusion](OneRowCanonizationAndRankSix/TwoCompatibilityNormalForms.md).
- [Two normal forms, minimum fibers, and rank bounds](OneRowCanonizationAndRankSix/TwoEquationNormalForms.md).
- [Rank exclusions for the mixed compatibility form](OneRowCanonizationAndRankSix/MixedTwoEquationRank.md).
- [Rank exclusions for the disjoint compatibility form](OneRowCanonizationAndRankSix/DisjointTwoEquationRank.md).
- [Selector rank drops and examples attaining the exact bound](OneRowCanonizationAndRankSix/SharpControlsAndRankDrops.md).
- [Lean proofs of the one-row signed-cut formulas](OneRowCanonizationAndRankSix/FormalComponents.md).

The written proofs give exact cofacial algorithms and ordinary rank bounds with arbitrary auxiliary coordinates. P versus NP and the unrestricted ordinary-rank conjecture remain open.
<!-- one-row-canonization-and-rank-six:end -->


<!-- four-and-ordinary-rank-and-canonization:start -->
### Ordinary rank eight for four independent AND gates

- [Ordinary AND rank and one-row NAE canonization](FourAndOrdinaryRankAndCanonization/RESULTS.md).
- [Complete four-gate ordinary rank proof and image bounds](FourAndOrdinaryRankAndCanonization/FourAndOrdinaryRank.md).
- [Binary rank-six specialization for alternating pencils](FourAndOrdinaryRankAndCanonization/BinaryRankSixPivot.md).
- [Streaming and query lower bounds for one-row NAE](FourAndOrdinaryRankAndCanonization/OneRowFirstBitLowerBounds.md).
- [Lean proofs of finite proof components](FourAndOrdinaryRankAndCanonization/FormalComponents.md).

The computer-assisted proof establishes the sharp ordinary rank bound for four gates with arbitrary auxiliaries. The canonization results give model-specific lower bounds for a fixed planar one-row family. P versus NP and the unrestricted ordinary-rank conjecture for more than four gates remain open.
<!-- four-and-ordinary-rank-and-canonization:end -->


<!-- five-and-rank-and-one-row-oracle-complexity:start -->
### Rank-eight image bounds and one-row NAE canonization

- [Five-gate ordinary rank and one-row oracle complexity](FiveAndRankAndOneRowOracleComplexity/RESULTS.md).
- [Rank-eight image bounds and five-gate rank-ten cases](FiveAndRankAndOneRowOracleComplexity/FiveGateRank.md).
- [Oracle complexity of shortest length and lexicographic bits](FiveAndRankAndOneRowOracleComplexity/OneRowOracleComplexity.md).
- [Lean proofs of finite and transcript components](FiveAndRankAndOneRowOracleComplexity/FormalComponents.md).

The proofs give a universal rank-eight image bound, reduce the remaining five-gate case, and classify two optimization tasks for one fixed planar one-row family. The unrestricted five-gate rank bound and P versus NP remain open.
<!-- five-and-rank-and-one-row-oracle-complexity:end -->


<!-- rank-eight-slices-and-approximate-canonization:start -->
### Further rank-eight exclusions and approximate one-row NAE canonization

- [Five-gate ordinary rank and approximate one-row canonization](RankEightSlicesAndApproximateCanonization/RESULTS.md).
- [Rank-eight exclusions in effective dimensions twelve and thirteen](RankEightSlicesAndApproximateCanonization/RemainingFiveGateRank.md).
- [Image bounds for high-mass exterior-pencil fibers](RankEightSlicesAndApproximateCanonization/ExteriorPencilSlices.md).
- [Coarse estimates and overlapping representatives for one-row NAE](RankEightSlicesAndApproximateCanonization/OneRowApproximateCanonization.md).
- [Lean proofs of local components](RankEightSlicesAndApproximateCanonization/FormalComponents.md).

The proofs give new rank-eight exclusions in dimensions twelve and thirteen and classify coarse length estimates and overlapping representative distributions for one-row NAE. The unrestricted five-gate rank bound and P versus NP remain open.
<!-- rank-eight-slices-and-approximate-canonization:end -->


<!-- twelve-dimensional-rank-and-compressed-canonization:start -->
### Dimension-twelve rank and compressed one-row NAE

- [Dimension-twelve rank and grammar-compressed one-row NAE](TwelveDimensionalRankAndCompressedCanonization/RESULTS.md).
- [Rank-eight exclusions in effective dimension twelve](TwelveDimensionalRankAndCompressedCanonization/TwelveDimensionalRank.md).
- [Image and exact-rank theorems for arbitrarily many AND gates](TwelveDimensionalRankAndCompressedCanonization/GeneralOrdinaryImageCapacity.md).
- [Canonization and estimates for grammar-compressed one-row NAE](TwelveDimensionalRankAndCompressedCanonization/CompressedOneRowCanonization.md).
- [Lean proofs of grammar clock components](TwelveDimensionalRankAndCompressedCanonization/FormalComponents.md).

The proofs exclude codimension-one contraction for positive rank-two pivots and give further rank bounds. One fixed planar read-two family classifies grammar-compressed canonization by P versus NP. The unrestricted five-gate rank bound and P versus NP remain open.
<!-- twelve-dimensional-rank-and-compressed-canonization:end -->


<!-- point-glued-cube-rank:start -->
- [A substitution criterion for point-glued cubes](PointGluedCubeRank/Proof.md). An informal proof of a sufficient condition for rank 13 over any field.
<!-- point-glued-cube-rank:end -->


<!-- eight-bridge-replay-lean:start -->
### [Lean replay for three-face bridges](EightBridgeReplayLean)

The nine-coordinate witness satisfies paired distance-three exchange and has the bridge property in both fibers on every proper face. Its full cube fails the bridge property. The geometry reduces the eight-coordinate exclusion to an independent opposite phase and the normalized opposite edges (49, 113) and (112, 113).

The mixed-phase replay refutes the 7,796 retained routes under its normalized geometric hypotheses. The odd-support replay refutes the 932 retained contexts under proper-face bridging and shortest-path hypotheses. Lean checks both corpora with kernel reduction. The orbit with opposite edge (113, 241) and entry directions (16, 32) has a kernel-checked exhaustive prefix search. The comprehensive dimension-eight exclusion requires the remaining coverage reductions.
<!-- eight-bridge-replay-lean:end -->


<!-- hexagon-crossover-theorems-dec-2026:start -->
### Matrix multiplication, optimal orientations, matrix positivity, and Frobenius lifts

- [Exact cost of matrix multiplication with inner dimension two](HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md). The cost is \(mn+m+n-1\) for formal scalar straight-line programs over every field, including counted nonscalar divisions.
- [Optimal orientations and tournament completions](HexagonCrossoverTheoremsDec2026/OptimalTournamentCompletions.md). A perfect-matching representation gives approximate counting and almost-uniform sampling. Exact counting becomes \(\#\mathrm{P}\)-complete at missing degree three.
- [Sharp Matrix-Putinar degree at transverse corners](HexagonCrossoverTheoremsDec2026/SharpMatrixCornerRates.md). The first omitted tensor product determines the margin exponent under the stated hypotheses. A two-ball lens gives a coupled affine example.
- [Prescribed spectra of rational Frobenius lifts](HexagonCrossoverTheoremsDec2026/FrobeniusLiftSpectra.md). Weil restrictions of Severi–Brauer varieties realize central subgroup characters as lift conditions for all powers, with fixed rational Chow motive and isomorphic good finite-ring models.
<!-- hexagon-crossover-theorems-dec-2026:end -->


<!-- december-overall-lean:start -->
- [Lean proofs of the first possible marked return](DecemberOverallLean/ObservationHorizon.lean), used in the exact quantum observation horizon.
<!-- december-overall-lean:end -->


<!-- december-overall-proofs:start -->
- [Quantum observation horizons](DecemberOverallProofs/QuantumObservationHorizon.md) with the exact mixed-emission bound and optimal fixed-instrument reconstruction.
- [Waring realization fibers](DecemberOverallProofs/WaringFibers.md) for the homogenized A_n singularity, with exact component counts and a forced-pure-power criterion.
- [Convex shattering and directed girth](DecemberOverallProofs/ConvexShatteringAndDirectedGirth.md), including the binary cutoff from dimension 16 and nearly linear dichromatic number at growing directed girth.
- [Depth-two support circuits](DecemberOverallProofs/SupportCircuitLowerBounds.md), with an unconditional linear-versus-superlinear dichotomy for square seeds over fixed finite fields, including disjointness.
<!-- december-overall-proofs:end -->


<!-- hexagon-crossover-theorems-ii:start -->
### Graph canonization, mutually unbiased measurements, and permanent and graph-tensor formulas

- [Ordinary and prescribed graph canonization](./HexagonCrossoverTheoremsII/MarkedIncidenceCanonization.md). A square-free graph class has deterministic logspace canonization and NP-complete prescribed prefix feasibility.
- [Synchronized powers of dimension-six MUB triples](./HexagonCrossoverTheoremsII/IsolatedMUBTensorPowers.md). The isolated triple has exact generalized compatibility at every power, a strict white-noise gap, and sharp pure-state collision minima.
- [Fourth-moment transitions for random permanents](./HexagonCrossoverTheoremsII/DeterminantTiltPermanent.md). The exact finite formulas give sharp asymptotics for determinant-weighted unit columns and Haar blocks across all mode scales.
- [Exact graph-tensor exponents for balanced deleted branches](./HexagonCrossoverTheoremsII/OddPathAndCycleGraphTensors.md). The formulas include every odd path complement and a weighted interpolation. A separate Ptolemy bound improves the metric endpoint for odd-cycle complements.
<!-- hexagon-crossover-theorems-ii:end -->


<!-- hexagon-crossover-lemmas:start -->
Lean components for matrix products and corners, Frobenius profiles, convex orientation costs, graph labels, unbiased bases, permanent moments, Gaussian cumulants, fair allocation, zeta zeros, and sliced polars.

[BrauerProfile](HexagonCrossoverLemmas/BrauerProfile.lean) · [CheapCopyIncrement](HexagonCrossoverLemmas/CheapCopyIncrement.lean) · [CoefficientVariation](HexagonCrossoverLemmas/CoefficientVariation.lean) · [FourthMomentIdentities](HexagonCrossoverLemmas/FourthMomentIdentities.lean) · [InnerTwoUpperBound](HexagonCrossoverLemmas/InnerTwoUpperBound.lean) · [IsolatedMUBPhases](HexagonCrossoverLemmas/IsolatedMUBPhases.lean) · [MatrixCornerIdentities](HexagonCrossoverLemmas/MatrixCornerIdentities.lean) · [MomentKernelBound](HexagonCrossoverLemmas/MomentKernelBound.lean) · [SlicedPolarScalarChecks](HexagonCrossoverLemmas/SlicedPolarScalarChecks.lean) · [SortedColumnBlock](HexagonCrossoverLemmas/SortedColumnBlock.lean) · [TournamentEndpointExchange](HexagonCrossoverLemmas/TournamentEndpointExchange.lean).
<!-- hexagon-crossover-lemmas:end -->


<!-- rational-chains-and-dynamics:start -->
Written proofs on [Kummer towers in stable-map evaluation fibres](RationalChainsAndDynamics/Kummer.md), [exact recurrence on convex Hamiltonian levels](RationalChainsAndDynamics/Hamiltonian.md), and [arithmetic in positive characteristic with a named rational-chain class](RationalChainsAndDynamics/PositiveCharacteristic.md).
<!-- rational-chains-and-dynamics:end -->


<!-- portfolio-projects-december:start -->
The [ranked guide to thirty MathProof project proofs](PortfolioReviewDecember/ProjectRanking.md) identifies the contribution of each proof, its mathematical predecessors, and subsequent results beyond the three Hexagon deposits.
<!-- portfolio-projects-december:end -->


<!-- eight-bridge-geometry-lean:start -->
### [Three-face bridges on the cube](EightBridgeGeometryLean/EightBridgeGeometry.lean)

Lean proves the nine-coordinate face-minimal witness, including both fibers on every proper face. The dimension-eight lemmas give the parity-adjusted path model, boundary isolation, the length lower bound of 14 for a failed pair, and the radial distances from the core. Lean also proves that the least obstruction dimension above seven is nine exactly when dimension eight is excluded. The file establishes the witness and these reductions.
<!-- eight-bridge-geometry-lean:end -->


<!-- artinian-relation-profiles:start -->
- [Relation degrees that force vanishing of negative derivations](ArtinianRelationProfiles/RelationProfiles.md). An exact degree test gives universal vanishing or a monomial realization for profiles of minimum degree at least the variable weight bound. It classifies the profiles near the sharp threshold and applies to rational fibrations and filtered local algebras.
<!-- artinian-relation-profiles:end -->


<!-- canonization-fusion:start -->
[Compressed canonization, representative agreement and structured reconstruction](CanonizationFusion/README.md) develops grammar-compressed monoids, approximate inversion of reversible channels, moment thresholds for randomized agreement, and the degree threshold for symmetric rank-two completion.
<!-- canonization-fusion:end -->


<!-- manin-lens-canonization:start -->
[Canonical witnesses across Manin/Lens](ManinLensCanonization/README.md) develops minimum-degree stable maps, arithmetic output recovery from bilinear systems, finite and infinite witness selection, and a reversible channel that realizes both finite canonization and analytic-complete inversion.
<!-- manin-lens-canonization:end -->


<!-- fusion-collisions-and-curvature:start -->
### Curvature probes, collision thresholds, fusion and meridian budgets

- [Critical heat entropy and scalar curvature](./FusionCollisionsAndCurvature/Yamabe.md). A centered heat profile recovers scalar curvature pointwise. On closed surfaces the critical concavity criterion is equivalent to nonnegative Gaussian curvature.
- [Sharp collision arity](./FusionCollisionsAndCurvature/Knotting.md). Countermodels attain the worst-case color threshold and determine the minimum squared-trace degree of an isolated correction.
- [Equal-energy fermionic fusion](./FusionCollisionsAndCurvature/Tensor.md). Endomorphisms need control energy at most four times the common signal energy. A second result optimizes endpoint interpolation for collinear determinant rows and permanent rows.
- [Graph surgery meridian budgets](./FusionCollisionsAndCurvature/MeridianBudgets.md). Positive meridian insertions recover a Tutte specialization, distinguish equal-determinant presentations and recover the nonbridge blocks in a specified family.
<!-- fusion-collisions-and-curvature:end -->


<!-- manin-lens-selection:start -->
[Exact optima and selection on Manin/Lens fibres](ManinLensSelection/README.md) gives vertical stable-map optimizers, geometric certificate counting, exact scalar pairing heights, finite witness selection degrees, and a canonical concave prior.
<!-- manin-lens-selection:end -->


<!-- product-tensors-and-monopole-counts:start -->
### Product tensor ranks, connected sums and finite counting

- [Polynomial product tensors](./ProductTensorsAndMonopoleCounts/Sunflower.md). One Hankel rank computes three tensor ranks. One extension-field bias recovers the quotient algebra type, and the first rank drop identifies the common variance of a univariate Gaussian mixture from exact moments.
- [Monopole degree bounds](./ProductTensorsAndMonopoleCounts/Monopole.md). A total degree bound of three times the charge parameter gives a common density-one set of powers for infinitely many spins of lens spaces.
- [Laplacian Bell scores](./ProductTensorsAndMonopoleCounts/Algorithms.md). Edge connectivity determines a sharp band of agreement. Sparse graphs admit exact score histograms and an independent counting application evaluates row-sparse permanents.
- [Entropic transport](./ProductTensorsAndMonopoleCounts/LogTransport.md). Rational log weights admit polynomial-bit approximation of the optimal coupling with exact output marginals.
- [Optimal predictors on digit windows](./ProductTensorsAndMonopoleCounts/DigitWindows.md). Mixed differences determine the exact cost of a predictor on joint count promises over any field.

These five articles give written proofs.
<!-- product-tensors-and-monopole-counts:end -->


<!-- manin-lens-synthesis:start -->
[Manin/Lens synthesis](ManinSynthesis/README.md) joins programmed stable-map costs with locally isomorphic Frobenius evaluators and develops genus-two intersection witnesses, exact relative extension classes, stationary Hopf-flow witness laws, and entropy-budget selection.
<!-- manin-lens-synthesis:end -->


<!-- manin-github-synthesis:start -->
[Manin/Lens GitHub synthesis](ManinGitHubSynthesis/README.md) gives exact split Pfaffian evaluator schemes, complete chain cost and firing spectra, Sinkhorn conductance, torsion trace laws, real certificate bounds, and sharp stationary posterior recovery.
<!-- manin-github-synthesis:end -->


<!-- universal-convex-fibres:start -->
### Universal convex fibres of a reversible Markov chain

[A written proof](./UniversalConvexFibres/ConvexFibres.md) constructs one strictly positive reversible countable Markov kernel for each prescribed contraction bound. Its exact observation fibres realize all negatively presented closed convex subsets of the Hilbert cube with uniform bi-Lipschitz control. The same fibres persist at each positive finite time. Finding one prior on the encoded nonempty compact family is equivalent to closed choice on Cantor space.
<!-- universal-convex-fibres:end -->


<!-- binary-kummer-division:start -->
### Binary Kummer division through stable maps

[A written proof](./BinaryKummerDivision/BinaryKummer.md) constructs one smooth canonically polarized target whose reduced minimum-degree evaluation families realize every multiplication cover of a fixed elliptic curve. For each m ≥ 2 the exact minimum degree is ⌊log₂ m⌋ + 3, with least residue degree m² at the chosen rational point in every geometrically nonempty degree. An exponential bound on finite minimum fibres proves optimal logarithmic growth on fixed projective targets.
<!-- binary-kummer-division:end -->


<!-- entropic-transport-spectrum:start -->
### Exact low-temperature entropic transport spectra

[A written proof](./EntropicTransportSpectrum/EntropicSpectrum.md) computes every normalized singular-gap exponent for complete finite rational transport with strictly positive rational marginals in polynomial bit time. A minimum spanning tree of the balanced entry rates gives the exponents with multiplicity. A quotient Laplacian gives the leading coefficients of repeated positive-rate bands.
<!-- entropic-transport-spectrum:end -->


<!-- manin-universal-ray-bundle:start -->
[Universal rational-curve path spaces](ManinUniversalRayBundle/README.md) realizes every compact zero-dimensional open family by paths of degree-two stable maps from one rational root. A companion fixed sphere-extension pair retains full computably enumerable complexity although deleting any four-simplex always allows extension.
<!-- manin-universal-ray-bundle:end -->


<!-- manin-lens-post-paper-companions:start -->
### Manin and Lens companion theorems

- [CheckpointSecondPolicy](ManinLensPostPaperCompanions/CheckpointSecondPolicy.lean) proves exact checkpoint-policy fibres and default-witness selection.
- [DerivativeAudit](ManinLensPostPaperCompanions/DerivativeAudit.lean) proves finite-cylinder tests for derivatives of compact Cantor sets.
- [Frames](ManinLensPostPaperCompanions/Frames.lean) proves normalization and coordinate transport for integral dual-number frames.
- [ManinSkewFourier](ManinLensPostPaperCompanions/ManinSkewFourier.lean) proves the Fourier pullback and label orbits of the Manin shear.
<!-- manin-lens-post-paper-companions:end -->


<!-- fortnow-grochow-lean-reductions:start -->
### Lean proofs of the padded-anchor reduction and shortlex search

The formalized reduction shows that a polynomial-time canonizer for the padded-anchor equivalence relation decides the verifier language by one fixed-exponent anchor query, including when the canonizer is certified by a bit-oracle Turing machine. The proofs also construct the least representative from exact-length prefix queries. The polynomial-time implementation of the invariant and the full complexity-class equivalence are separate proof obligations. [Anchor reduction](FortnowGrochowLean/OracleAnchorReduction.lean) · [Shortlex search](FortnowGrochowLean/ShortlexSearch.lean)
<!-- fortnow-grochow-lean-reductions:end -->


<!-- canonization-follow-ups:start -->
- **Canonization follow-ups.** Informal proofs of [resource bounds for complete invariants and canonical forms](CanonizationFollowUps/ResourceBounds.md), a [collapse from three-member promise equivalence classes](CanonizationFollowUps/PromiseEquivalence.md), and a [shortlex dichotomy for abelian graph-incidence groups](CanonizationFollowUps/GraphIncidence.md).
<!-- canonization-follow-ups:end -->


<!-- rational-bilinear-geometry:start -->
- [Four factored bilinear equations and a Tate cubic](RationalBilinearGeometry/TateFourRows.lean). The proofs identify the exceptional four-weight rational feasibility system with points outside the marked locus on an explicit cubic, compute its discriminant, and give rational witnesses. [Weight pairing](RationalBilinearGeometry/ReciprocalPairing.lean), [finite marking](RationalBilinearGeometry/MarkedGroup.lean), and [opposite vertices](RationalBilinearGeometry/QuadrilateralPairs.lean).
- [Arithmetic traces as products of linear forms](RationalBilinearGeometry/CircuitBilinear.lean) and [polynomial zeros as singular four-diagonal pencils](RationalBilinearGeometry/SparseBandPencil.lean). The constructions preserve rational feasibility.
- [Pairwise bilinear equations](RationalBilinearGeometry/BilinearGeometry.lean) and [two-slice tensor completion](RationalBilinearGeometry/TensorSlice.lean). The proofs give transfer and cycle criteria, an exact minimum-rank dichotomy on two permutation supports, and a partial tensor with different minimum ranks over the rationals and the reals.
<!-- rational-bilinear-geometry:end -->


<!-- rational-bilinear-extensions:start -->
- [Four extensions of rational bilinear feasibility](RationalBilinearExtensions/FourExtensions.md). Written proofs on unit equations and curves, ternary interactions, local and global rank-one tensor completion, and tridiagonal Hermitian realizations of polynomial zeros.
<!-- rational-bilinear-extensions:end -->


<!-- bilinear-presentations:start -->
- **Tensor rank of bilinear presentations of Boolean functions.** Present f by quadratic equations with guessed variables. Over F_2 the least tensor rank R and the nondeterministic multiplicative complexity satisfy R <= NMC <= 2R + d - 1, sharp in both terms. Over the reals, rank is at most four times border rank plus one, so passing to border rank does not collapse presentations. Over F_2, flattening rank along the equations is polynomially equivalent to nondeterministic circuit size, while slice, partition and analytic rank are at most n - 1 for every function. Informal written proofs, self-checked, for review. [Proofs and scope](BilinearPresentations/README.md)
<!-- bilinear-presentations:end -->


<!-- satisfiability-at-the-border:start -->
- **Satisfiability at the border.** Every rank encoding of SAT can be padded, keeping its rank gap, so that border rank, asymptotic rank, subrank, slice rank and geometric rank depend only on the format. Deciding whether an n x n x N tensor has subrank n is NP-hard over every field, even when its border subrank is promised to be n. NP-hardness of border rank is not settled. Informal written proofs, self-checked, for review. [Proofs and scope](SatisfiabilityAtTheBorder/README.md)
<!-- satisfiability-at-the-border:end -->


<!-- bit-bounded-pairings:start -->
- **One-value pairings with a bit budget.** Prescribe one integral dot product per edge of a bipartite graph, with vectors in Z^r whose entries have at most K bits, K written in binary. For r = 2 this is NP-complete. For every r >= 3 it is NEXP-complete, hence unconditionally not in NP and without polynomial-size ACC^0 circuits. Modulo the product of all primes below 2^n, where numbers have similar length, it is only Pi_2^p-complete. Key step: an integer equation that sums data over exponentially many primes. Informal written proofs, self-checked, for review. [Proofs and scope](BitBoundedPairings/README.md)
<!-- bit-bounded-pairings:end -->


<!-- symmetry-and-satisfiability:start -->
- **What symmetry and multiplicities can see of satisfiability.** A VNP-complete polynomial E that counts satisfying assignments is polystable and characterised by its symmetries. Its linear symmetries refute a formula exactly when the polynomial-time BLP+AIP relaxation does (characteristic 0). Over F_q the symmetries characterise E iff q - 1 does not divide its degree. For sums of M + 1 powers of linear forms, and for tensors of border rank n + 1, no multiplicity obstruction exists in an explicit cone around rectangular weights, whatever the target. Informal written proofs, self-checked, for review. [Proofs and scope](SymmetryAndSatisfiability/README.md)
<!-- symmetry-and-satisfiability:end -->


<!-- diophantine-witness-exponents:start -->
- **How long must Diophantine witnesses be?** For a Diophantine set S let e(S) be the least exponent such that some definition has witnesses of about n^e(S) bits. Then e(S) is 0 or at least 1, and, given Yu's proof of NP = D, the finite values are dense in [1, infinity). For one fixed pairing graph with the labels as input, solvability modulo p^k (p fixed, k in binary) is in P, and modulo all primes below B it is in P^FACTORING under GRH and can be factoring-hard. Informal written proofs, self-checked, for review. [Proofs and scope](DiophantineWitnessExponents/README.md)
<!-- diophantine-witness-exponents:end -->


<!-- sun-xie-bilinear-crossovers:start -->
- [Five Diophantine witnesses in bilinear systems and marked extension](SunXieBilinearCrossovers/PROOF.md). Written reductions from Sun and Xie's preprint give a fixed six-left-variable bilinear map, seven left variables for one varying right-hand entry, and c.e.-complete integral solvability with solutions after every prime inversion. Includes five-slot determinant and fixed marked-extension consequences.
<!-- sun-xie-bilinear-crossovers:end -->


<!-- bounded-integer-operations:start -->
- **TC^0 is a bounded number of integer operations.** A family of functions on n-bit integers is in non-uniform TC^0 iff it is computed by a bounded number of +, -, x and floor divisions on integers of polynomial length, with constants depending only on n; one whole layer of threshold gates costs 14 operations. Given Yu's packing theorem, uniform TC^0 is exactly the composition closure of x + y, x - y (cut off at 0), floor(x/y) and 2^(|x||y|), and every #P function counts the zeros over N of one fixed polynomial, all of them short. Informal written proofs, self-checked, for review. [Proofs and scope](BoundedIntegerOperations/README.md)
<!-- bounded-integer-operations:end -->


<!-- quadratic-integral-fibres:start -->
- [Integral and local points of a fixed quadratic system](QuadraticIntegralFibres/QuadraticIntegralFibres.lean). The Lean proofs show that this system has a rational point for each rational parameter and a point for every residue parameter modulo every positive integer. Over the integers it is solvable exactly when the parameter is zero.
<!-- quadratic-integral-fibres:end -->


<!-- sparse-rank-one-sat:start -->
- [Sparse rank-one equations for 3-SAT](SparseRankOneSAT/SparseRankOneSAT.lean). The Lean proof gives a bijection between satisfying idempotent assignments and normalized rank-one solutions over any commutative ring. Over a field the idempotent coordinates are Boolean.
<!-- sparse-rank-one-sat:end -->


<!-- short-solutions-polynomial-rings:start -->
- **NP = D over F_q[t].** For every odd prime power q, each NP set of polynomials over F_q is the projection of one fixed polynomial equation over F_q[t]: members have solutions of polynomial degree, and non-members have no solutions of any degree. The proof does not use Yu's theorem over Z; Frobenius makes composition of polynomials Diophantine with short witnesses. Also, the Bhargava–Burungale definition of Z in Q forces exponentially long witnesses, and (given Yu) NP = D over Q holds iff Z has a definition in Q with short ones, which is open. Informal written proofs, self-checked, for review. [Proofs and scope](ShortSolutionsPolynomialRings/README.md)
<!-- short-solutions-polynomial-rings:end -->


<!-- small-integral-fibre:start -->
- [Integral and rational points of a quadratic conic system](SmallIntegralFibre/SmallIntegralFibre.lean). The integral system is solvable exactly at parameter zero and the rational system is solvable at every parameter. The Lean proofs also give congruence lifting when the modulus divides six times the squared parameter, a bound over ordered fields, and the nonvanishing gradient of the affine conic over every field.
<!-- small-integral-fibre:end -->


<!-- short-proof-np-equals-d:start -->
- **A short proof of NP = D.** One fixed polynomial tests bitwise inclusion a ⊆ b of n-bit integers with integer witnesses of about n^8 bits, and has no zero of any size when inclusion fails. Hence NP = D (first proved by Yu, whose estimate has an exponent above 10^599000): nondeterministic one-tape time t costs about t^16 bits. The proof needs only Pell equations, Padé approximations to the logarithm and the Chinese remainder theorem; it also gives short Diophantine definitions of binomial coefficients and factorials. NP = D is proved in Lean 4 with no sorry; the exponents and the rest are informal, self-checked and for review. [Proofs and scope](ShortProofNPEqualsD/README.md)
<!-- short-proof-np-equals-d:end -->

<!-- bounded-arithmetic-np-equals-d:start -->
- **Bounded arithmetic proves NP = D.** Buss's theory S¹₂ proves that every NP formula is equivalent to one polynomial equation, with no bound on the solutions. Hence IΔ₀+Ω₁ proves the MRDP theorem exactly when it proves NP = coNP, which turns the 1982 question of Gaifman and Dimitracopoulos into a question about complexity classes (still open); S¹₂ proves MRDP exactly when it proves P = NP. The proof excludes long solutions by an elementary descent on t² = s⁴ − 2d⁴, replacing a theorem on heights of elliptic curves. A second set of files locates where unconditional methods stop: AC⁰ with # and multiplication as a relation provably fails MRDP, while making n^ε-bit multiplication total turns the question into NP ⊆ TC⁰. Informal written proofs, self-checked, for review. [Proofs and scope](BoundedArithmeticNPEqualsD/README.md)
<!-- bounded-arithmetic-np-equals-d:end -->


<!-- local-extension-universality:start -->
- **Every extension problem is a retraction onto the 2-sphere, prime by prime.** From any extension problem into a finite simply connected target, in any dimension, one computes a 4-complex containing a 2-sphere such that the original map extends exactly when the 4-complex retracts onto the sphere, and the same holds simultaneously after localizing or completing at any primes. Consequently extension into all p-completions is decidable, uniformly in the target and dimension, while extension into all p-localizations (or one) is c.e.-complete, given the Bhargava–Burungale definition of Z in Q. Informal written proofs, self-checked, for review. [Proofs and scope](LocalExtensionUniversality/README.md)
<!-- local-extension-universality:end -->


<!-- unconditional-natural-proofs-barrier:start -->
- **From VP ≠ VNP to varieties without easy equations.** Given the recent border form of VP ≠ VNP, there is an explicit variety of dimension N^o(1) in N-space none of whose equations, of any degree, has polynomial-size circuits, and no polynomial-size equation separates permanents of subexponential size from all polynomials. Win-win: for tensors of small border rank, non-rigid matrices and the like, either every low-degree equation needs superpolynomial circuits, or one fixed explicit point, with N^o(1) bits of randomness, escapes. Neither branch is decided. Informal written proofs, self-checked, for review. [Proofs and scope](UnconditionalNaturalProofsBarrier/README.md)
<!-- unconditional-natural-proofs-barrier:end -->


<!-- certified-gadget-synthesis:start -->
- **Certified algebraic gadget synthesis (Lean).** [Quadratic-to-Koszul compilation](CertifiedGadgetSynthesis/QuadraticToKoszul.lean) returns finite differential data and proves exact solution-fibre preservation for integer sparse quadratic systems. The bilinear stage minimizes left width within the vertex-cover family and uses two left coordinates on nonempty stars. The exterior algebra formalization also separates linearly dependent differentials into closed generators, retaining the closed factor for the full differential algebra. [Bilinear output synthesis](CertifiedGadgetSynthesis/BilinearOutputSynthesis.lean) checks integral consistency and searches for determinant-based coordinate certificates. [Integer gadget synthesis](CertifiedGadgetSynthesis/IntegerGadgetSynthesis.lean) certifies the smallest supplied presentation with accepted two-way certificates and checks an example reducing eleven equations to five. The vertex-cover reduction is based on Hansen and Jaumard, and the exterior change of basis is the standard Koszul construction. These are algebraic theorems, with no claim of a new topological undecidability threshold.
<!-- certified-gadget-synthesis:end -->


<!-- bounded-width-extension:start -->
- **Extension problems on sources of bounded width.** Fix a finite simply connected target and a dimension. On sources of bounded pathwidth the extension problem is NC^1-complete when the relevant homotopy groups are finite (and not all zero), in P when the target is rationally an H-space in that range, and otherwise undecidable, so the NP-complete cases disappear. Unconditionally, for finite homotopy, a one-pass algorithm on width w needs about w^2 bits of memory if the Postnikov stage is an H-space and 2^(cw) bits if not. With no width bound, the finite H-space case is complete for coMod_m logspace. Informal written proofs, self-checked, for review. [Proofs and scope](BoundedWidthExtension/README.md)
<!-- bounded-width-extension:end -->


<!-- manifold-extension-cutoffs:start -->
- **Extension cutoffs of closed simply connected manifolds.** For a closed simply connected n-manifold Y, extending maps into Y from sources of dimension at most n is undecidable unless Y is rationally a product of odd spheres or has rational cohomology Q[x]/x^(k+1) tensor an exterior algebra on odd classes of total degree below |x|. The possible values of the undecidability cutoff are determined for every n up to a realisation question about rational projective spaces. For a fixed map f of spheres, deciding whether a class factors through f is c.e.-complete if f has nonzero Hopf invariant and decidable otherwise. Informal written proofs, self-checked, for review. [Proofs and scope](ManifoldExtensionCutoffs/README.md)
<!-- manifold-extension-cutoffs:end -->


<!-- czupor-proof-crossovers:start -->
### Four crossovers from Ábel Czupor’s proofs

Four prose proofs give consequences of Czupor’s published Lean results. [Densest k-Subgraph](CzuporProofCrossovers/DensestKSubgraph.md) transfers the gap to permutation overlap and to a fixed-margin sign problem for normalized quartics on a capped cone. [KPZ](CzuporProofCrossovers/KPZGridComposition.md) gives the sharp uniform grid-composition bound. [Finite semigroups](CzuporProofCrossovers/FiniteSemigroupIdentityBases.md) transfers finite-basis undecidability to a binary Cayley-table encoding. [Arveson–Douglas](CzuporProofCrossovers/ArvesonDouglas.md) obtains the weak Schatten bound from graded rank growth and truncation error.
<!-- czupor-proof-crossovers:end -->


<!-- sphere-extension-compilation:start -->
- **Four-cell constructions for extension into the two-sphere (Lean).** [Product and disk attachments](SphereExtensionCompilation/FourCellTopology.lean) realize the product of two two-spheres by attaching one Euclidean four-cell to their wedge, with the characteristic maps identified. [Signed attaching words](SphereExtensionCompilation/SphereWord.lean), [finite wedge cells](SphereExtensionCompilation/FiniteWedgeCells.lean), and [the cup-square row compiler](SphereExtensionCompilation/CupRowAttachment.lean) give actual marked spaces with one four-cell per equation and characterize extension by nullhomotopy of the corresponding composites. [Finite integer cup-square solvability](SphereExtensionCompilation/IntegerCupSquareInput.lean) is undecidable even for sparse rows and even targets, using the existing Manin single-file module. [Barycentric extension](SphereExtensionCompilation/FiniteSphereExtension.lean) covers all valid simplicial inputs with unmarked simplices of dimension at most two, and [integer linear consistency](SphereExtensionCompilation/IntegerLinearConsistency.lean) is decidable. The Lean proof of the sharp cutoff requires the Whitehead degree calculation, effective simplicial realization of the hard instances, and the general dimension-three extension criterion.
<!-- sphere-extension-compilation:end -->


<!-- marked-conic-chart:start -->
- [Coefficient ideals in a marked conic chart](MarkedConicChart/ConicChart.lean). For every commutative ring R and every c in R, each ideal of R is recovered by extension to R[X,Y]/(XY-c) and contraction to R.
<!-- marked-conic-chart:end -->


<!-- manin72-formalization:start -->
- [Manin Conjecture 7.2 and arithmetic over number rings](Manin72Formalization/Manin72.lean). Lean verifies the equivalence with undecidability of arithmetic gates over number rings, frame rigidity, computable enumerability, and the conversion from field polynomial systems to fraction equations. Many-one completeness follows from integer definability in number rings.
<!-- manin72-formalization:end -->


<!-- singlefold-crossovers:start -->
### Singlefold Diophantine crossovers

- [Exact entanglement spectra](SinglefoldCrossovers/CommutingTensorNetworkHierarchy.md) prove the four arithmetic hierarchy completeness results for one commuting rational matrix-product bulk and its square-grid counterpart.
- [Singlefold trace quotients](SinglefoldCrossovers/SinglefoldHeightAndTrace.md) give canonical trace-fibre representatives on abelian varieties over number fields.
- [Binary quadratic counts](SinglefoldCrossovers/BinaryQuadraticCounts.md) give a parsimonious reduction from subset sum and an application to finite transporter counts.
- [Short singlefold verification](SinglefoldCrossovers/SinglefoldBitwiseInclusion.md) gives polynomial-length witnesses for powers and native binary bitwise inclusion.
- [Finite integral point fibres](SinglefoldCrossovers/FiniteIntegralPointFibres.md) gives an exact four-square fibre formula and finite integral point sets in smooth quartic complements.
<!-- singlefold-crossovers:end -->


<!-- totaro-variety-isomorphism:start -->
### Undecidability of algebraic variety isomorphism

[Proof](VarietyIsomorphismUndecidable/VarietyIsomorphismUndecidable.md) gives undecidability over the algebraic numbers for smooth geometrically integral affine varieties of a fixed dimension, with one comparison variety fixed. It also gives independent quasi-affine and fixed-normalization constructions.
<!-- totaro-variety-isomorphism:end -->


<!-- smooth-projective-isomorphism-computable-field:start -->
### Isomorphism of smooth projective surfaces over a computable field

[Proof](ProjectiveIsomorphismComputableField/ProjectiveIsomorphismComputableField.md) constructs smooth projective geometrically integral surfaces over one fixed computably presented algebraically closed field of characteristic zero. Their isomorphism relation realizes a universal computably enumerable equivalence relation. The inputs use named elements of that field, which can be transcendental.
<!-- smooth-projective-isomorphism-computable-field:end -->


<!-- resolution-contact-lemma:start -->
- [Finite-sum lemma for guarded exact lifting](ResolutionCrossovers/UnprotectedContact.lean), with a Lean proof.
<!-- resolution-contact-lemma:end -->


<!-- resolution-crossovers:start -->
- [Laurent-series rational-point decision and enumeration](ResolutionCrossovers/LaurentSeriesDecision.md), using the announced finite-field resolution theorem.
- [Exact smooth projective realizations over global fields](ResolutionCrossovers/ExactProjectiveRationalPoints.md), preserving rational-point sets over a prescribed finite family of extensions. The dimension-preserving regular construction uses strict log resolution.
- [Guarded exact lifting](ResolutionCrossovers/GuardedExactLifting.md) and [ramification profiles](ResolutionCrossovers/RamificationProfiles.md) for local tensor certificates, from strict log resolution.
- [Equal-characteristic ramification profiles](ResolutionCrossovers/LaurentTensorProfiles.md) for Laurent-series tensor certificates.
- [Kummer ramification and semistable models](ResolutionCrossovers/KummerRamification.md), with an attained ramification minimum for point existence and an exact inertia criterion for the entire fibre.
<!-- resolution-crossovers:end -->


<!-- inseparable-determinant-phase:start -->
- [An exact power-series determinant-phase lemma](TensorDeterminantSpecialization/InseparablePhase.lean), with a Lean proof.
<!-- inseparable-determinant-phase:end -->


<!-- tensor-determinant-specialization:start -->
- [Tensor determinant phases under specialization](TensorDeterminantSpecialization/ExactPhaseSpecialization.md). Integral recovery within the ordinary geometric orbit, and purely inseparable lifting for nonreduced stabilizers.
- [Geometric rank-frame reduction](TensorDeterminantSpecialization/GeometricRankFrames.md) to ordinary tensor isomorphism over the same fixed finite field.
- [Balanced block specialization](TensorDeterminantSpecialization/BalancedBlocks.md) and [exact rectangular multiplication transporters](TensorDeterminantSpecialization/RectangularTransporters.md).
- [Central-simple tensor orientation](TensorDeterminantSpecialization/CentralSimpleTensorVolume.md) and [cyclic arithmetic probes and norm tests](TensorDeterminantSpecialization/CyclicProbesAndNormTests.md).
<!-- tensor-determinant-specialization:end -->


<!-- short-integer-program-roots:start -->
- [Roots of short integer programs and threshold circuits](ShortIntegerProgramRoots/README.md). Root finding for straight-line integer programs is polynomial-time up to two operations and NP-complete from three (randomized, without RH) and five (deterministic). Digit parity needs at least half of the square root of log n constant-divisor floors without products. Exact threshold-depth dictionary and transfer theorems with operation counts. NEXP not in TC0 remains open.
<!-- short-integer-program-roots:end -->


<!-- hypersurface-hasse-principle:start -->
- [Étale Brauer–Manin failure on smooth hypersurfaces](HypersurfaceHassePrinciple/README.md). Local solvability is decidable; undecidability of rational points on smooth hypersurfaces would force infinitely many Hasse failures, all defeating étale Brauer–Manin, reducing the problem to Poonen's question 12(iii). No-go results for guards, fibrations and fixed Brauer groups. The problem remains open.
<!-- hypersurface-hasse-principle:end -->


<!-- homotopy-domination-degree-one:start -->
- [Homotopy domination and degree-one maps are undecidable](HomotopyDominationAndDegreeOne/README.md). For simply connected finite complexes, "is Y a homotopy retract of X" with no inclusion given is computably enumerable complete, already for Y = S² × S³; existence of a degree-one map between simply connected closed manifolds is computably enumerable complete, already onto S² × S⁵ × S⁸. [Exact mapping degree sets](HomotopyDominationAndDegreeOne/MappingDegreeSets.md): the degrees of maps onto this target are the first coordinates of integer zeros of quadratic forms, so every fixed nonzero degree is undecidable and nonzero degree is equivalent to Hilbert's tenth problem over Q on this family. Homotopy equivalence has no such cutoff. Informal written proofs, checked once independently, not refereed.
<!-- homotopy-domination-degree-one:end -->


<!-- scheme-of-lines-sharp-bounds:start -->
- [Degree and dimension bounds for schemes of lines on smooth hypersurfaces](SchemeOfLinesSharpBounds/README.md). Over C the scheme of lines of a smooth degree-d hypersurface in P^N can be non-reduced exactly when d ≥ N ≥ 4 (existence and the cases d ≤ 4 proved here; 5 ≤ d ≤ N−1 is prior art, Yu arXiv:2610.38812). Sharp local bounds: embedding dimension ≤ 2N−6 and at most d−3 local equations. Effective universality in P^{κ(W)+3} with necessary conditions. For smooth curves the minimal N is 5 outside an explicit sparse set of genera (genus formula 2(d−3)(γ−1) = dg(d²−4d+5) for curves of lines on threefolds; quintic threefolds excluded by parity). Explicit smooth threefolds of every degree d ≥ 4 with non-conical curves of lines: B(x₀,x₁) + f(y₂,y₃) = D_d(y₄, x₀·l(y₂,y₃)) with D_d(α+β, αβ) = α^d + β^d (degree 6: genus 145, surface degree 72); whether F₁ can be a smooth curve in degree ≥ 6 remains open. Informal written proofs, not independently audited.
<!-- scheme-of-lines-sharp-bounds:end -->


<!-- turing-machines-in-fixed-tensors:start -->
**Turing machines in one fixed tensor (extensions of `2612.00619`).** Informal written proofs, for review, no novelty claim; prior work found by two literature checks is listed in the index. Every S-machine of Sapir–Birget–Rips sits distance-exactly in one explicit concise bilinear map over $\mathbb Z$, with integer-vector marks; on one fixed such map, for arbitrary integer-vector inputs, zero-graph connectivity is c.e.-complete and bounded distance is NP-complete (unary bound) and NEXP-complete (binary bound); distance is $\asymp (T+|u|)^3$ per input, and between $T+|u|$ and $(T+|u|)^{1+\varepsilon}$ given a preprint; a nondeterministic time hierarchy on one fixed tensor. Strong clocks (every non-accepted element of the free group stays disconnected) exist at a given cost exactly when positive words can be generated symmetrically at that cost; machines with unguarded registers accept only coset languages. A general realisation lemma, an any-degree version, distance-exact alternating and symmetric doublings, and a fixed class-2 nilpotent group with c.e. / NP / NEXP-complete commuting-graph problems. Smoothness at order 3: over every infinite field every projective scheme is the scheme of lines of a smooth complete intersection of quadrics and of a smooth linear section of a Segre variety; for each $D$ this can be arranged so that all rational curves of degree $\le D$ are controlled, giving fixed smooth machines for chains of bounded degree; a lower bound for the number of quadrics. Characteristic $p$: the machine map modulo $p$ is the machine over $\mathrm{SL}_2(\mathbb F_p)$, with a lifting lemma and an NP-completeness statement. Limits: no bounded-time test reads a stack symbol or a nonzero counter in these gadgets; polynomial integer marks and the any-degree clause exclude each other for a stated class. On smooth hypersurfaces: distance-exact S-machine embeddings, unconditional undecidability of lines over $\mathbb R(t)$, equivalence with projective points over every computable infinite field; no fixed order of a single symmetric tensor is universal. Candidates set aside and open questions are listed. [Index and proofs](TuringMachinesInFixedTensors/README.md)
<!-- turing-machines-in-fixed-tensors:end -->


<!-- entire-functions-hilbert-tenth:start -->
### Hilbert's tenth problem for entire functions of four or more variables

[EntireFunctionsHilbertTenth](EntireFunctionsHilbertTenth): for every n >= 4, solvability in entire functions of n variables of polynomial systems over Z[z_1..z_n] is undecidable, in the plain ring language with no evaluation predicate. It comes from an undecidable extension problem for holomorphic maps from singular affine 4-folds into the quadric z^2 + uv = 1, through the Oka principle with interpolation; the only hardness input is DPRM. One variable is shown to be out of reach of the method. Informal written proof, not independently audited; it rests on the Oka principle for reduced singular Stein spaces as stated in Forstneric's surveys, and priority has had only light searches.
<!-- entire-functions-hilbert-tenth:end -->


<!-- polynomial-mapping-degree-sets:start -->
### Mapping degree sets: polynomial images without a marking

[PolynomialMappingDegreeSets](PolynomialMappingDegreeSets): for every one-variable integer polynomial q, the set {0} ∪ q(Z) ∪ −q(Z) is the set of mapping degrees between two closed oriented 8-manifolds; in particular {±n²}, which contains no infinite arithmetic progression. Conditional on the existence of a closed hyperbolic 3-manifold with first Betti number 2 and no isometries, for which no source was found. Only symmetric sets arise; squares without signs, primes and general computably enumerable sets remain open. Informal written proof, not independently audited.
<!-- polynomial-mapping-degree-sets:end -->


<!-- bilinear-uses-and-isotopes:start -->
### The homogeneous bilinear problem for anisotropic maps

[BilinearUsesAndIsotopes](BilinearUsesAndIsotopes): for a square bilinear map with no rational zero divisors, the homogeneous problem is Hilbert's tenth problem over the division algebra the map induces; in prime dimension it is either the problem over a number field or exactly the problem over Q, and both occur in dimension 3. Deciding whether a bilinear map has rational zero divisors is itself equivalent to Hilbert's tenth problem over Q and is not a local condition. Also a rank and subrank sandwich for systems that use a bilinear map a bounded number of times (low weight, see the README). Informal written proofs, not independently audited.
<!-- bilinear-uses-and-isotopes:end -->


<!-- few-left-unknowns-pinning:start -->
### Few left unknowns: pinning, periodicity, and what five would need

[FewLeftUnknownsPinning](FewLeftUnknownsPinning): a negative report. Undecidability of integer bilinear systems with five left unknowns is not reached; every variant of the Sun–Xie construction examined costs six. Recorded for further work: a fixed form taking the value ±1 can replace the anchor (free when a Pell pair is present), solution sets are periodic along lines, systems whose right unknowns each occur in one row are decidable, and three left unknowns already contain the problem of ternary forms representing ±1. Informal written proofs, not independently audited; the cost count was read from an unaudited preprint.
<!-- few-left-unknowns-pinning:end -->

<!-- hexagon-manin-crossovers:start -->
### Hexagon × Manin crossovers

[HexagonManinCrossovers](HexagonManinCrossovers): results from Hexagon deposits crossed with the fixed-bilinear undecidability theorem. Fixed-B undecidability over Q for all B is equivalent to HTP being undecidable over all number fields. Noetherian algebras of GK dimension ≤ 1 and truncated free products have undecidable bilinear problems. A five-element monoid has undecidable functor extension in dimension 4. Kochen–Specker orthogonal representations in R³ with non-parallel vectors are ∃R-complete. Extension problems are definable in rank logic only at H-spaces. Over C every fixed bilinear problem is equivalent to Hilbert's Nullstellensatz. Informal written proofs, not independently audited; several clauses are conditional on unverified Hexagon works.
<!-- hexagon-manin-crossovers:end -->


<!-- uncomputable-multiplication-counts:start -->
### Counting multiplications: uncomputable over Z and Q(t), decidable for single quadratic forms

[UncomputableMultiplicationCounts](UncomputableMultiplicationCounts): there is one fixed r_0 such that deciding whether an r_0 x r_0 x r_0 integer tensor has rank at most r_0 over Z is undecidable (a fixed-threshold strengthening of Shitov's theorem). For a single quadratic form over a field the least number of multiplications is rank minus Witt index, computable over Q. Border rank over Q is decidable in the Zariski, Euclidean and p-adic senses. Tensor rank, Waring rank and multi-output multiplication counts are undecidable over Q(t), R(t), F_q(t) and C(t_1,t_2), given the known Hilbert's tenth results for those fields. Over Q itself everything remains equivalent to Hilbert's tenth problem over Q (prior art, Shitov). Informal written proofs, not independently audited; much of the territory is prior art and the tables say which parts.
<!-- uncomputable-multiplication-counts:end -->


<!-- resolution-fallout-20261206:start -->
- [Fallout of resolution of singularities in positive and mixed characteristic](ResolutionFallout/README.md). Consequences of the Lean resolution project posted by Bhatt and Kollár on 6 December 2026, each labelled as conditional on that project's statements as its PDF expositions give them: hypothesis (R4) for large F-finite fields, Denef–Schoutens for all henselian equicharacteristic DVRs, Kartas's Conjecture R, the Esnault–Levine–Wittenberg index theorem in every residue characteristic, Bittner and Larsen–Lunts in characteristic p, rationality and computability of Igusa's zeta function over F_q((t)), decidability of the existential theory of function-field adèles, computability of resolution over finite fields and over Z, integral Voevodsky motives in characteristic p. Independent of that project: K₀(Var_C) is not reduced (a square-zero class from abelian varieties with definite quaternion multiplication); the Hasse principle for Châtelet surfaces with irreducible quartic over global function fields of odd characteristic, and with it Poonen's undecidability of rational points there; computability of singular loci over Z; decidability of bilinear systems over F_q[[t]]. With a statement audit and a list of what does not follow. Informal, for review, not independently audited.
<!-- resolution-fallout-20261206:end -->


<!-- unconditional-and-chiral-degree-sets:start -->
### Mapping degree sets II: unconditional polynomial images, and squares in residue classes

[UnconditionalAndChiralDegreeSets](UnconditionalAndChiralDegreeSets): the rigidity hypothesis of [PolynomialMappingDegreeSets](PolynomialMappingDegreeSets) is removed, using the asymmetric hyperbolic manifolds of Belolipetsky–Lubotzky and a simplicial-volume bound, so {0} ∪ ±q(Z) is a mapping degree set of closed 8-manifolds for every one-variable integer polynomial q. New asymmetric sets: {0} ∪ {d² : d ≡ a (mod m)} is a degree set of closed 7-manifolds. A symmetrised polynomial image can never be {0} ∪ ±primes, and odd-rank torus designs give only symmetric sets. Informal written proofs, not independently audited; the Betti-number bound is read off from a proof in the cited paper and Sullivan's theorem is cited from memory.
<!-- unconditional-and-chiral-degree-sets:end -->


<!-- polynomial-mapping-degree-sets-correction:start -->
### Correction to PolynomialMappingDegreeSets

The first version of [PolynomialMappingDegreeSets](PolynomialMappingDegreeSets) said that {±n²} lies outside every class of mapping degree sets realised in the literature because it contains no infinite arithmetic progression. That was wrong: {0} ∪ {n²} = D(CP², CP²) is classical, and norm-form value sets without infinite progressions are realised in arXiv 2607.27993. The folder now says so; what it adds is {0} ∪ ±q(Z) for every one-variable integer polynomial q. Its hypothesis has been removed in [UnconditionalAndChiralDegreeSets](UnconditionalAndChiralDegreeSets).
<!-- polynomial-mapping-degree-sets-correction:end -->


<!-- mapping-degree-set-obstructions:start -->
- [Which sets of integers are mapping degree sets? An infinite primitive example, obstructions and reductions](MappingDegreeSetObstructions/README.md). There are closed oriented 4-manifolds M, N with D(M, N) = {0} ∪ {u³ + 2v³ : gcd(u, v) = 1}: an infinite degree set closed under multiplication by no integer |a| ≥ 2 (by Mahler's theorem). The target is the filiform nilmanifold # T⁴; a Kurosh/Bass–Serre/Euler-characteristic argument shows every nonzero-degree map is π₁-surjective on each side. Also: connected sums of nilpotent pieces realize intersections of value sets of forms in Plücker coordinates (for example, D = {0, 1, 2, …} in dimension 10); obstruction lemmas; transfer rigidity. Written proofs, self-checked, not refereed; Diophantine universality and the c.e. degree-set conjecture remain open.
<!-- mapping-degree-set-obstructions:end -->

<!-- few-left-unknowns-three-to-five:start -->
### Few left unknowns, 3 ≤ r ≤ 5

[FewLeftUnknownsThreeToFive](FewLeftUnknownsThreeToFive): integer bilinear systems with r left unknowns. BLIN_1 is in P and BLIN_2 is NP-hard, so r = 3–5 are NP-hard. Deciding BLIN_3 would decide sums of three cubes, and curve-level effectivity (effective Mordell, Siegel, abc) does not suffice. BLIN_3 is stratified, with a Hasse principle on its main stratum in the linear cases. Pell-orbit encodings cannot read the exponent as an integer at r = 3. Sun–Xie cannot be re-encoded to five without a new sign gadget. None of r = 3, 4, 5 is settled. Informal written proofs, not independently audited.
<!-- few-left-unknowns-three-to-five:end -->


<!-- natural-proofs-barrier-tradeoff:start -->
### The exponent in the algebraic natural-proofs barrier: trade-off and optimality

[NaturalProofsBarrierTradeoff](NaturalProofsBarrierTradeoff): partly a negative report. The exponent 3/4 of [UnconditionalNaturalProofsBarrier](UnconditionalNaturalProofsBarrier) cannot be lowered to 1/2 with the present input: that folder already uses the Hamiltonian-cycle border bound of hexagon 2611.00954, an input exponent γ gives exactly the threshold 1/γ, and any improvement along the same route would itself prove a new permanent lower bound. Positive part: a general trade-off theorem, and a re-reading in which the degree-d slice of VNP has no equations of border size poly(N) for d → ∞ with d = o((log n)^(1/3)), for all large n. Checked consistent with the known efficient equations for bounded-coefficient points. Informal written proofs, not independently audited; conditional on the cited border lower bound, which is not independently refereed.
<!-- natural-proofs-barrier-tradeoff:end -->


<!-- real-function-rings-hilbert-tenth:start -->
### Hilbert's tenth problem for rings of real functions of two or more variables

[RealFunctionRingsHilbertTenth](RealFunctionRingsHilbertTenth): for n ≥ 2 and R any of the continuous, C^k, smooth, real-analytic or Nash functions on Rⁿ, solvability in R of polynomial systems with coefficients in Z[x₁,…,xₙ] (plain ring language) is undecidable. One family of systems with 11 unknowns and 6 equations, indexed by group words, works for all five rings at once: the equations force a map of the plane into an open semialgebraic set with prescribed polynomial values on the unit circle, so solvability is the word problem of a fixed finitely presented group. Informal proof, checked once by hand; rests on Novikov–Boone and on the Whitney and Efroymson approximation theorems (cited, not re-read). One variable is open. Priority not established: only a light literature search was made.
<!-- real-function-rings-hilbert-tenth:end -->

<!-- bilinear-three-left-unknowns:start -->
### Integer bilinear systems with three left unknowns

[BilinearThreeLeftUnknowns](BilinearThreeLeftUnknowns): BLIN_r ≡ RGD_r for every r. BLIN_3 is exactly integral points on arithmetic log pairs over blow-ups of P²_Z. Instances with determinantal data of degree ≤ 2 are decidable, using arithmetic purity of strong approximation for Spin. Curve strata are decidable in genus 0, in genus 1 with integrality, and otherwise under Sha finiteness or Stoll's conjecture. A variable-base Lucas pair inside BLIN_3 shows its index only modulo a polynomial in the base. BLIN_3 itself remains open. Informal written proofs, not independently audited.
<!-- bilinear-three-left-unknowns:end -->


<!-- k0-var-not-reduced-20261206:start -->
- [The Grothendieck ring of varieties is not reduced](GrothendieckRingNotReduced/README.md). Now for every field of characteristic 0 (fourth pass). Nonzero square-zero classes x = [I ⊗_O A] − [A] in K₀(Var_k), where End_k(A) = O is a maximal order of a definite quaternion algebra of class number ≥ 2 and I a non-principal ideal: Poonen's zero-divisor argument run where cancellation fails. Explicit over Q (a Weil restriction of a twisted CM elliptic curve, dimension 4) and over Q(i) (a surface); also over C and Q̄, with nilpotents of every order and minimal dimensions. Informal, for review, not independently audited; prior art searched for and not found.
<!-- k0-var-not-reduced-20261206:end -->


<!-- chatelet-function-fields-20261206:start -->
- [Châtelet surfaces over global function fields, and undecidability of rational points](ChateletFunctionFields/README.md). Over global function fields of odd characteristic, Brauer–Manin is the only obstruction to the Hasse principle for every Châtelet surface (the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem, both the Hasse principle and weak approximation), by class-field-theoretic descent, a fibration into two-quadric intersections in P⁵, and Tian's theorem; with it, Poonen's 2009 undecidability of rational points over these fields, with a repaired generic-smoothness step and an effectivity status stated exactly. Informal, for review, not independently audited.
<!-- chatelet-function-fields-20261206:end -->

<!-- bilinear-four-left-unknowns:start -->
### Integer bilinear systems with four left unknowns

[BilinearFourLeftUnknowns](BilinearFourLeftUnknowns): BLIN_3 with constant-coefficient order on the right unknowns is undecidable, unconditionally, via Matiyasevich–Robinson. BLIN_4 lies between HTP over Z in 3 unknowns and its 4-unknown linear extension, and is undecidable under Sun's 2017 conjecture. The decidable part is independent of r. HTP never enters through the main stratum. The Lucas and Pell-frame encodings at r = 4 cannot read an exponent as an integer. BLIN_4 itself remains open. Informal written proofs, not independently audited.
<!-- bilinear-four-left-unknowns:end -->


<!-- multiplicative-complexity-thresholds:start -->
### How few products, quadratic equations and 4-cells make integer solvability undecidable

[MultiplicativeComplexityThresholds](MultiplicativeComplexityThresholds): explicit thresholds replacing the crude 7888 of BilinearUsesAndIsotopes. Linear systems with n product constraints are undecidable for n ≥ 107 (50 shared products plus 19 positivity conditions at 3 products each); systems of k quadratic equations for k ≥ 54; extension to S² over 4-dimensional pairs with c relative 4-cells is many-one equivalent to c quadratic equations, so 2 ≤ c* ≤ 54; CP² with s top cells for s ≥ 40. These numbers are CONDITIONAL on a 2026 preprint universal system (Sun, arXiv 2609.01594v3; equations re-read, proof not audited); from a published system the bounds are 241 and 112. Also: positivity costs 3 products and at least 2, nonvanishing costs 1; a map of the decidable part of two product constraints, with the residual reduced to a cubic surface PQT = γT² + δT + uP + vQ + d with congruence conditions (open). Informal hand counts, shown in full, checked once.
<!-- multiplicative-complexity-thresholds:end -->


<!-- hilbert-tenth-entire-two-variables:start -->
### Hilbert's tenth problem for entire functions of two variables

[HilbertTenthEntireTwoVariables](HilbertTenthEntireTwoVariables): solvability of polynomial systems with coefficients in Z[z₁,…,zₙ] in the ring of entire functions on Cⁿ is undecidable for every n ≥ 2, in the plain ring language with no evaluation predicate; likewise on the open ball and polydisc. This lowers the bound n ≥ 4 of EntireFunctionsHilbertTenth and uses a smooth source. The target is the punctured affine cone over a plane cubic without complex multiplication (an Oka manifold with Heisenberg-type fundamental group); extension of a map from a smooth affine surface cut out of a power of the curve is governed by one cup product, whose transcendental part forces integer scalars and whose algebraic part encodes an integer quadratic system. Informal proof, checked once by hand, not independently audited; rests on the Oka principle with interpolation (cited through a survey and a paper; the book source was not read), the Néron–Severi group of a power of a curve without complex multiplication, Lefschetz and Bertini theorems, and effectivity by search. One variable is untouched and provably out of reach of the method. Priority not established: only a light literature search was made.
<!-- hilbert-tenth-entire-two-variables:end -->


<!-- symmetric-ce-degree-sets:start -->
### Every symmetric computably enumerable set containing 0 is a mapping degree set

[SymmetricComputablyEnumerableDegreeSets](SymmetricComputablyEnumerableDegreeSets): solves Problem B* of PolynomialMappingDegreeSets. For every integer polynomial P there is an alternating trilinear form μ with functionals α, γ whose value set S(μ;α,γ) is exactly ±{t : P(t,y) = 0 for some y}; hence, with Theorem A* of UnconditionalAndChiralDegreeSets and the Davis–Putnam–Robinson–Matiyasevich theorem, every symmetric computably enumerable set of integers containing 0 is the set of mapping degrees between two closed oriented 8-manifolds (for example 0 with ± the primes, or ± an undecidable set). With the Löh–Uschold bound this is an if-and-only-if for symmetric sets. The algebra (a frame forcing a unit, and a gadget making two vectors parallel to a third so that cross terms can be shifted away) is self-contained and was re-derived once; the topological corollary is conditional on Sullivan's realisation theorem (cited from memory) and on the sources of Theorem A*. Asymmetric sets remain open. No novelty claim beyond the five degree-set papers listed in the folder.
<!-- symmetric-ce-degree-sets:end -->


<!-- real-function-rings-one-variable:start -->
### Hilbert's tenth problem for real function rings in one variable is decidable

[RealFunctionRingsOneVariable](RealFunctionRingsOneVariable): for continuous, C^k, smooth, real-analytic and Nash functions on the line, solvability of polynomial systems with coefficients in Z[x] is decidable, so the undecidability threshold n ≥ 2 of RealFunctionRingsHilbertTenth is sharp. Criteria: a chain of connected components over the intervals of a Hardt-trivial partition, linked at the exceptional points by common closure points (continuous), matching one-sided k-jets (C^k), a Nash germ (smooth), or a continuous section on a resolution (analytic, which coincides with Nash). The five problems are pairwise different except analytic = Nash, and each is hard for the existential theory of the reals. Informal proofs, checked once by hand; the smooth case cites Artin and Greenberg approximation, the analytic case Hironaka resolution and Efroymson approximation; the circle case and the semialgebraic-witness corollary are sketches. Novelty not established: light literature check; the related published work read concerns linear systems.
<!-- real-function-rings-one-variable:end -->


<!-- real-function-rings-hilbert-tenth-update:start -->
### Update to RealFunctionRingsHilbertTenth

[RealFunctionRingsHilbertTenth](RealFunctionRingsHilbertTenth): update notes added. The one-variable case listed there as open is decidable (RealFunctionRingsOneVariable), and the complex comparison with n ≥ 4 is superseded by HilbertTenthEntireTwoVariables (n ≥ 2). No mathematical change to the folder.
<!-- real-function-rings-hilbert-tenth-update:end -->

<!-- combined-theorems-across-packages:start -->
### Combined theorems across the December 2026 packages

[CombinedTheoremsAcrossPackages](CombinedTheoremsAcrossPackages): theorems obtained by combining recent packages. One closed aspherical 8-manifold whose mapping degree sets are exactly the symmetric c.e. sets containing 0, with degree-set questions complete at levels Σ⁰₁ to Σ⁰₄. Every fixed nonzero bilinear map has an undecidable system problem over entire functions of n ≥ 2 variables, Q(t), C(t₁,t₂) and (for centres with a real place) real function rings, while germ and power-series rings are decidable. An explicit fixed threshold for undecidable tensor rank over Z. Isomorphism of schemes of lines is universal on a family whose own isomorphism problem is decidable. The Grothendieck ring cannot see these constructions. Informal written proofs, not independently audited; every result inherits the conditions of its ingredients.
<!-- combined-theorems-across-packages:end -->


<!-- two-product-systems-decidable:start -->
### Two product constraints: integer solvability is decidable

[TwoProductSystemsDecidable](TwoProductSystemsDecidable): linear systems over Z with two product constraints l·l' = l'' are decidable, so the least undecidable number of products is between 3 and 107. The step: an instance whose 2n arguments are independent reduces to finitely many instances with one product fewer (shift each product so that it no longer depends on its own factors; the largest product then has a bounded factor). This settles the cubic-surface family left open in MultiplicativeComplexityThresholds, whose integer points lie on explicit affine lines plus a finite computable set; the divisor heuristic and the analogy with sums of three cubes suggested there are withdrawn. Also: a test family where the integral Hasse principle fails (hand table), decidable and open strata of two quadratic equations (the generic stratum conditional on Birch's theorem), and sums of three cubes and the congruent number problem expressed with 4 products. Informal proofs, checked once by hand; the cases outside the new step quote Grunewald–Segal and Baker–Coates (not re-read). The size argument is elementary and may be known; no priority is claimed.
<!-- two-product-systems-decidable:end -->


<!-- multiplicative-complexity-thresholds-correction:start -->
### Correction to MultiplicativeComplexityThresholds

[MultiplicativeComplexityThresholds](MultiplicativeComplexityThresholds): the residual family of two product constraints, listed there as open with reasons why standard methods would not apply, is decidable by an elementary argument (TwoProductSystemsDecidable). Correction notes added at the top of README and Proof; the gap for products is 3 ≤ m* ≤ 107. The upper bounds 107, 54, 40 and the exchange rates are unaffected.
<!-- multiplicative-complexity-thresholds-correction:end -->


<!-- grothendieck-ring-nilradical:start -->
### The nilradical of the Grothendieck ring of varieties

[GrothendieckRingNilradical](GrothendieckRingNilradical): extends the non-reducedness of K₀(Var_C). The nilradical is not nilpotent and has rank 2^ℵ₀. Nilpotents among abelian varieties are exactly the non-cancellation differences, which need a multiplicity-one type III factor; the minimal dimension is 4. The two varieties are not derived equivalent. Some nonzero square-zero element is killed by L. K₀(Var_k) is non-reduced over Q, every number field, R, Q₂, Q_p (p ≥ 11), Q̄, and all algebraically or real closed fields of characteristic 0, using Weil restriction twisted by Swan's stably free modules. Open: survival after inverting L. Informal written proofs, not independently audited.
<!-- grothendieck-ring-nilradical:end -->


<!-- hilbert-tenth-sandwich-function-rings:start -->
### Hilbert's tenth problem for every ring of functions between Q[z₁,z₂] and the continuous functions

[HilbertTenthSandwichFunctionRings](HilbertTenthSandwichFunctionRings): if R is a Q-algebra with a ring homomorphism to the continuous complex functions on a space T, and g₁, g₂ ∈ R are such that (g₁, g₂): T → C² has a continuous section over some ball, then solvability in R of polynomial systems with coefficients in Z[g₁, g₂] is undecidable. This covers every ring between Q[z₁,z₂] and the continuous functions on C² (polynomials, entire functions of finite order or exponential type, all entire functions, smooth and continuous functions), rings of functions on any open subset of Cⁿ for n ≥ 2, and holomorphic functions on any irreducible affine variety of dimension ≥ 2. The construction of HilbertTenthEntireTwoVariables is renormalised by a quadratic lift of the Néron–Severi map (theorem of the cube) so that a solvable integer system gives a polynomial solution, while an unsolvable one has no continuous solution over a ball; the Oka principle and Cartan's Theorem B drop out. Informal proof, written once and re-derived once on a second reading; not independently audited; rests on the Néron–Severi group of a power of a curve without complex multiplication, Lefschetz and Bertini theorems, and effectivity by search. One variable, rings not containing Q, and a single constant remain open. No literature search was made for the continuous and finite-order cases; no priority is claimed (polynomial rings are Denef's theorem).
<!-- hilbert-tenth-sandwich-function-rings:end -->


<!-- hilbert-tenth-entire-two-variables-update:start -->
### Update to HilbertTenthEntireTwoVariables

[HilbertTenthEntireTwoVariables](HilbertTenthEntireTwoVariables): update note added. HilbertTenthSandwichFunctionRings removes the dependence on the Oka principle with interpolation and settles the open items on finite order and on general Stein manifolds (given two independent constants). No mathematical change to the folder.
<!-- hilbert-tenth-entire-two-variables-update:end -->


<!-- real-function-rings-dimension-dichotomy:start -->
### Hilbert's tenth problem for real function rings: a dimension dichotomy

[RealFunctionRingsDimensionDichotomy](RealFunctionRingsDimensionDichotomy): for a real algebraic (or semialgebraic) set X of dimension at least 2, solvability of polynomial systems is undecidable in every ring of continuous real functions on X that contains the restrictions of global Nash functions, with one computable family of systems for all such rings (so for continuous, C^k, smooth, analytic and Nash functions under every usual definition; spheres, tori, open sets, singular X included). On curves it is decidable for continuous functions, for all five classes on nonsingular curves, for smooth functions on any algebraic curve (sketch), for C^k at ordinary singular points, and for the analytic and Nash sheaf rings (sketch); C^k at cusps and tacnodes and Nash neighbourhood rings on singular curves are open. For germs at the origin of R^n: C^k germs are undecidable for n at least 3 (homogeneous cone construction), decidable for n = 1, open for n = 2; smooth, analytic, Nash and formal germs are decidable for every n, conditional on quoted approximation theorems. Informal proofs, written once and re-read once (the undecidable side and the germ theorem re-derived); not independently audited; no literature search, no priority claimed.
<!-- real-function-rings-dimension-dichotomy:end -->


<!-- one-signed-ce-degree-sets:start -->
### One-signed computably enumerable sets are mapping degree sets

[OneSignedComputablyEnumerableDegreeSets](OneSignedComputablyEnumerableDegreeSets): every computably enumerable set of non-negative integers containing 0 (likewise non-positive) is the mapping degree set D(M,N) of closed oriented 8-manifolds, for example {0} together with the primes. The proof intersects the symmetric realisation of SymmetricComputablyEnumerableDegreeSets with the pair (connected sum of 19 copies of CP⁴, CP⁴), whose degree set is the non-negative integers by Hilbert–Waring; a connected sum of targets intersects degree sets, and for infinite sets the handle construction of Costoya–Muñoz–Viruel is replaced by a gluing lemma for maps surjective on fundamental groups. As a corollary, with a product theorem of Costoya–Muñoz–Valverde-Morales–Viruel, every geometric progression together with 0 is a mapping degree set, which as we read it is a question of Neofytidis–Wang–Wang. Mixed-sign asymmetric sets, such as {0, −1} with the primes, remain open and are reduced to the half-cofinite sets. Informal proofs, written once and re-read once; the gluing lemma was read only as stated in a survey, and the result inherits the status of the symmetric theorem; not independently audited, no priority claimed.
<!-- one-signed-ce-degree-sets:end -->


<!-- manin72-full-formalization:start -->
[Manin72FullFormalization](Manin72FullFormalization/README.md) — **Manin's Conjecture 7.2: Lean formalization from named classical results.** `ManinKP.ZywinaRegion.manin72_zywina_classical` proves 7.2 (no algorithm decides solvability of any nonzero integral bilinear form) from seven named classical hypotheses: `PrimeAP3NumberField` (Kai; van der Corput, Mitsui), `CasselsSelmerRatio` (Cassels 1965), `RayClassPrimes` (Hecke/Chebotarev), `QuadraticReciprocityK` (Hilbert reciprocity), `DyadicSquareClassCount`, `WeakApproxSquareClasses` and `MultiquadraticFrobenius` (Chebotarev), plus Siegel's four-squares theorem as the one axiom (now proved in the v4.36 files; WeakApprox, Dyadic and RayClassPrimes also proved; PrimeAP3 now reduced to Kai's Cor 9.2, whose Siegel and zero-free inputs are proved, see README); `#print axioms` (2026-12-07) is `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares`, no sorry. Proved: Mordell–Weil (Stoll port), Poonen's construction, the totally real base case and all of Zywina §2–§4 (route: Zywina Thm 1.2 → rank stability → Poonen → 7.2). Each hypothesis was checked against its source (2026-12-07): all are true classical theorems stated faithfully. Machine-checked in Lean 4.33 / Mathlib v4.33; informal review pending.
<!-- manin72-full-formalization:end -->


<!-- continuous-complex-one-variable-20261207:start -->
### ContinuousComplexFunctionsOneVariable
Hilbert's tenth problem over C(C,C) (continuous complex functions of one complex variable, coefficients in Q̄[z], plain language included) is **decidable**; the two-variable sandwich method has no one-variable analogue; strict gaps C[z] ⊊ O(C) ⊊ C(C,C) for solvability. O(C) remains open. Written proof, not independently audited. [Package](ContinuousComplexFunctionsOneVariable/)
<!-- continuous-complex-one-variable-20261207:end -->


<!-- real-function-rings-singular-curves-20261207:start -->
### RealFunctionRingsSingularCurves
Real Hilbert's tenth problem on singular curves: solvability in C¹(X) is **decidable** for every real algebraic curve X (cusps, tacnodes included); global, neighbourhood and local Nash/analytic rings coincide on real algebraic curves (closes the Nash neighbourhood case); naive jet criteria at cusps fail (explicit counterexample). C^k (k ≥ 2) at cusps and germs at 0 ∈ R² remain open. Written proof, not independently audited. [Package](RealFunctionRingsSingularCurves/)
<!-- real-function-rings-singular-curves-20261207:end -->


<!-- three-product-systems-strata-20261207:start -->
### ThreeProductSystemsStrata
Three-product systems H_3: closed systems reduce to H_{n−1} (bounded partner, any n); every exact-rank-3 H_3 instance decidable; H_2 decidable using only Grunewald–Segal; deficiency-closing gadget (closed H_m undecidable for m ≥ 214, conditional on Sun's system); decidable strata map for H_3; congruent numbers as an exact-rank-2 three-product system plus Y ≠ 0. H_3 itself remains open. Written proof, not independently audited. [Package](ThreeProductSystemsStrata/)
<!-- three-product-systems-strata-20261207:end -->


<!-- sign-selecting-degree-sets-20261207:start -->
### SignSelectingDegreeSets
Mixed-sign computably enumerable mapping-degree sets: for m ≥ 3 and 2ρ ≢ 0 (mod m), every c.e. A with 0 ∈ A ⊆ (ρ+mZ) ∪ mZ whose mZ-part is symmetric or one-signed is D(M,N) for closed oriented 8-manifolds (e.g. {0} ∪ (1+3Z), undecidable mixed-sign sets). Proved no-go: these methods cannot reach Z_{≤1}, which remains open. Inherits the conditions of the symmetric and one-signed packages. Written proof, not independently audited. [Package](SignSelectingDegreeSets/)
<!-- sign-selecting-degree-sets-20261207:end -->


<!-- smooth-entire-one-complex-variable-20261207:start -->
### SmoothEntireFunctionsOneComplexVariable
One complex variable, beyond continuity: finite-generic-fibre systems have only polynomial continuous solutions (decidable, uniform across C[z] ⊆ R ⊆ C(C,C)); Hölder ladder a^m b^n = z separates C(C,C) from C^∞/C^ω; Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊆ Sol(C^∞) ⊊ Sol(C(C,C)); H10 over C[z, z̄] undecidable. Decidability over O(C), C^ω, C^∞ remains open. Written proof, not independently audited. [Package](SmoothEntireFunctionsOneComplexVariable/)
<!-- smooth-entire-one-complex-variable-20261207:end -->


<!-- three-product-genus-one-20261207:start -->
### ThreeProductGenusOneCurves
Three-product systems and genus-one curves: split-pencil rank-2 instances reduce to H_2 (closes every rank-1 degenerate stratum); a smooth genus-1 curve cut by two quadrics in the span of three rational products always has rational points (six planes cut it in rational points), so three-product presentations of 2-coverings of congruent-number curves exist only when the covering already has a point; the Lind–Reichardt curve has no three-product presentation. H_3 itself remains open. Written proof, not independently audited. [Package](ThreeProductGenusOneCurves/)
<!-- three-product-genus-one-20261207:end -->


<!-- analytic-nash-singular-curves-20261207:start -->
### AnalyticNashSingularCurvesAndRigidGerms
Real H10 on singular curves, analytic side: decidable for local real-analytic and local Nash functions on every real algebraic curve, with the same solvable systems (rigorous proof of the earlier sketched Theorem 6, so all six analytic/Nash rings on singular curves are now unconditionally decidable); C^k germs at 0 ∈ Rⁿ decidable for systems with finite generic fibres. General C⁰/C^k germs in R² and C^k (k ≥ 2) at cusps remain open. Written proof, not independently audited. [Package](AnalyticNashSingularCurvesAndRigidGerms/)
<!-- analytic-nash-singular-curves-20261207:end -->


<!-- continuous-sections-over-curves-20261207:start -->
### ContinuousSectionsOverCurves
Continuous sections of complex algebraic families over curves: decidable over smooth affine curves and open semialgebraic U ⊆ C (rigorous); coupling criterion over any curve (∏[x_i,y_i]∏λ_b = 1 with λ_b in local sets); homological obstruction over compact curves, necessary always and sufficient when fibre π₁ is abelian, so P¹/compact bases decidable for such families; explicit family with sections on every chart but none over P¹. Non-abelian fibre groups over compact bases remain open. Written proof, not independently audited. [Package](ContinuousSectionsOverCurves/)
<!-- continuous-sections-over-curves-20261207:end -->


<!-- real-analytic-vs-smooth-20261207:start -->
### RealAnalyticVersusSmoothOneComplexVariable
The solvability chain Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊊ Sol(C^∞) ⊊ Sol(C(C,C)) is strict: a disjoint-bump system is smoothly solvable but unsolvable in every integral domain of the interval (also Gevrey vs quasianalytic). In domain rings, H10 reduces effectively to systems with irreducible generic fibre. Decidability over O(C), C^ω, C^∞ remains open. Elementary; no novelty claimed. Written proof, not independently audited. [Package](RealAnalyticVersusSmoothOneComplexVariable/)
<!-- real-analytic-vs-smooth-20261207:end -->


<!-- product-pell-reciprocity-20261207:start -->
### ProductPellReciprocityObstruction
Three-product systems, product × Pell stratum: the instance pq = r, r² − 2t² = 1, 4 | t, p ≡ 3 (mod 8) has no integer solution yet is solvable modulo every n and over R (every prime divisor of r is ≡ 1 mod 8), so the integral Hasse principle fails in H_3 and any decision procedure there needs a reciprocity step. H_3 itself remains open. Elementary; no novelty claimed. Written proof, not independently audited. [Package](ProductPellReciprocityObstruction/)
<!-- product-pell-reciprocity-20261207:end -->


<!-- ck-cusps-tacnodes-20261207:start -->
### DifferentiableFunctionsOnCuspsAndTacnodes
C^k restriction criterion at double points y² = xⁿu(x) (even/odd parts against polynomials with the sharp k+½ threshold on the cusp); H10 for C^k germs at such points decidable with semialgebraic solutions; H10(C^k(X)), 1 ≤ k < ∞, decidable on every plane real algebraic curve with only ordinary or double singular points (cusps, tacnodes, all y² = p(x)). Multiplicity ≥ 3 tangent branches and germs at 0 ∈ R² remain open. Written proof, not independently audited. [Package](DifferentiableFunctionsOnCuspsAndTacnodes/)
<!-- ck-cusps-tacnodes-20261207:end -->


<!-- degree-set-unions-aspherical-20261207:start -->
### DegreeSetUnionsOverAsphericalTargets
Union lemma for mapping degree sets: for n ≥ 4, surgery on M_1#M_2 realising π₁ = π₁M_1 × π₁M_2 gives D(M,N) = D(M_1,N) ∪ D(M_2,N) for every closed aspherical target N with π₁ not virtually abelian, so such targets' degree sets are closed under unions, sums and negation. A half-cofinite degree set H = Z_{≤0} ∪ D(X,X) (X a torus mapping torus, x⁴ − x + 1) with H ∪ −H = Z, outside all previously known classes. Z_{≤1} remains open. Written proof, not independently audited. [Package](DegreeSetUnionsOverAsphericalTargets/)
<!-- degree-set-unions-aspherical-20261207:end -->


<!-- sections-sphere-one-degeneration-20261207:start -->
### SectionsOverTheSphereWithOneDegeneration
Continuous sections of complex algebraic families over P¹ with at most one degenerate fibre: a section exists iff a Milnor-tube loop class lies in the image of a monodromy-fixed Milnor-fibre component; decidable for LERF fibre groups, in particular for every family of relative dimension 1. Two degenerate fibres (twisted coset conjugacy) and higher genus bases remain open. Written proof, not independently audited. [Package](SectionsOverTheSphereWithOneDegeneration/)
<!-- sections-sphere-one-degeneration-20261207:end -->


<!-- positive-transitive-hilbert-lattices-20261207:start -->
### PositiveTransitiveOperatorsOnHilbertLattices
Invariant subspaces for positive operators on Hilbert lattices: a positive operator locally quasinilpotent at an atom always has a nontrivial closed invariant subspace; hence (using Hexagon 2612.00658, Thm 1.1) a Hilbert lattice of dimension ≥ 2 carries a positive quasinilpotent operator without nontrivial closed invariant subspaces iff it is separable and atomless. The 2612.00658 operator lies in a simple non-unital AF algebra with K₀ = ℤ[1/2] containing no nonzero compacts. Positive transitive operators on ℓ² remain open. Written proof, not independently audited. [Package](PositiveTransitiveOperatorsOnHilbertLattices/)
<!-- positive-transitive-hilbert-lattices-20261207:end -->


<!-- stellar-certificates-pl-20261207:start -->
### StellarCertificatesForPLProblems
Stellar certificates for PL problems: via Hexagon 2612.00685 (or Adiprasito–Pak), K PL-embeds in ℝᵈ iff an iterated stellar subdivision of K is a subcomplex of one of the d-simplex; for d ≥ 5 the shortest such certificate is not computably bounded (Matoušek–Tancer–Wagner), and the number of stellar moves recognising PL m-spheres (m ≥ 5) is not computably bounded (Novikov). Written proof, not independently audited. [Package](StellarCertificatesForPLProblems/)
<!-- stellar-certificates-pl-20261207:end -->


<!-- ck-plane-curve-singularities-20261207:start -->
### DifferentiableFunctionsOnPlaneCurveSingularities
Divided-difference criterion for C^k restrictions at every point of every plane real algebraic curve (Newton interpolation on the k+1 branches nearest in contact order + Whitney extension); H10 for C^k germs and for C^k(X), 1 ≤ k < ∞, decidable on every plane curve over the real algebraic numbers, with semialgebraic witnesses. Example: (0, 0, x³) on y(y−x²)(y+x²) = 0 is C¹ but not C², invisible to jet and pairwise tests. Space curves and germs at 0 ∈ R² remain open. Written proof, not independently audited. [Package](DifferentiableFunctionsOnPlaneCurveSingularities/)
<!-- ck-plane-curve-singularities-20261207:end -->


<!-- product-pell-brauer-manin-20261207:start -->
### ProductPellBrauerManinAndDivisorClasses
Product × Pell stratum of three-product systems: the earlier Hasse failure is an integral Brauer–Manin obstruction (three quaternion algebras); 2-adic order law for prime divisors of Pell terms (primes ≡ 5, 7 mod 8 never divide, every prime ≡ 3 mod 8 does); complete solvability criterion for pq = r, r² − 2t² = 1, p ≡ a (mod m), 2^e | t (solvable iff e ≤ 1 or a ≡ ±1 mod gcd(m, 2^{e+2})); new mod-16 Hasse failures not explained by the quaternion group. H_3 overall remains open. Written proof, not independently audited. [Package](ProductPellBrauerManinAndDivisorClasses/)
<!-- product-pell-brauer-manin-20261207:end -->


<!-- entire-solutions-trdeg-one-20261207:start -->
### EntireSolutionsOfTranscendenceDegreeOne
Hilbert's tenth problem over entire functions O(C), one variable: entire solutions of transcendence degree 1 exist only over rational fibres with ≤ 2 punctures (A¹ or a torus) — hyperbolic fibres force algebraic sections (big Picard for families, Imayoshi/Noguchi); A¹ and split-torus cases decided by jet criteria; all entire solutions of the Pell equation a² − (z² − 1)b² = 1 classified (a = ±cosh Φ, Φ = nτ + sinh τ·k(cosh τ)), so Denef's evaluation step fails in O(C). For curve-fibre systems without torus components, O(C)-solvability = Q̄[z]-solvability. Decidability of H10 over O(C) remains open. Written proof, not independently audited. [Package](EntireSolutionsOfTranscendenceDegreeOne/)
<!-- entire-solutions-trdeg-one-20261207:end -->


<!-- kulikov-models-mod-res-20261207:start -->
### KulikovModelsModuloSemistableReduction
K3 surfaces: Theorem D of the Resolution Lean project (as printed) supplies the semistable-reduction hypothesis of Hexagon 2612.00677, so every K3 surface over an excellent henselian DVR with perfect residue field acquires a Kulikov model after a finite extension, and the Chiarellotto–Lazda–Liedtke Néron–Ogg–Shafarevich criterion holds for every K3 surface, in mixed characteristic for all p (including 2, 3) and, updated, in equal characteristic too (only CLL's Assumption (★) is needed; Frobenius twists satisfy the separable version). Conditional on the Resolution statements. Written proof, not independently audited. [Package](KulikovModelsModuloSemistableReduction/)
<!-- kulikov-models-mod-res-20261207:end -->


<!-- lct-limits-char-p-20261207:start -->
### LogCanonicalThresholdLimitsCharP
Log canonical thresholds in characteristic p: under log principalization (Resolution Thm B(iii), as printed) the closure of T_{n,p} equals the set of thresholds of ideals in K[[x]], all rational; updated with a characteristic-free generic-point lemma, height reduction, and, unconditionally for n = 2, T_{2,p} = monomial-ideal thresholds ∪ {0}, independent of p and closed. Closedness for n ≥ 3 reduced to one obstruction; open. Written proof, not independently audited. [Package](LogCanonicalThresholdLimitsCharP/)
<!-- lct-limits-char-p-20261207:end -->


<!-- hk-fourfold-motivic-20261207:start -->
### HyperKahlerFourfoldMotivicConsequences
Hyper-Kähler fourfolds: conditional on Hexagon 2612.00691 (b₂ ≥ 5 and deformation classification), André's theorem applies to every projective HK fourfold (Mumford–Tate and Tate for divisors, Shafarevich-type finiteness), and the André motive is abelian with Mumford–Tate in all codimensions, so Hodge ⇔ Tate. Written proof, not independently audited. [Package](HyperKahlerFourfoldMotivicConsequences/)
<!-- hk-fourfold-motivic-20261207:end -->


<!-- apolar-scheme-regularity-20261207:start -->
### MinimalApolarSchemeRegularity
Apolar schemes: unconditional bound reg(W) ≤ len(W) − n; updated with a block theorem (local pieces with m³ = 0, one-dimensional socle) giving reg = κ − 1 on the whole moduli family of Hexagon 2612.00669, and, conditional on its §4, reg = max(2, κ − 1) for every minimal apolar scheme of F_{κ,m} when m > κ³ + 11κ² + 12κ. Written proof, not independently audited. [Package](MinimalApolarSchemeRegularity/)
<!-- apolar-scheme-regularity-20261207:end -->


<!-- finite-hspace-prime-spectra-20261207:start -->
### FiniteHSpaceExtensionPrimeSpectra
Prime spectra of finite extension problems: for Y finite simply connected with finite π_i (i < d), if the Postnikov stage P_{d−1}Y is an H-space then the extension template has strictly cyclic idempotent polymorphisms of every arity coprime to m = ∏P_Y, and the set of primes p for which it pp-constructs linear equations over F_p is exactly P_Y (all primes otherwise). Conditional on Hexagon 2612.00676 / 2612.00692: EXT(Y,d), and the bits of the strict-extension count, are definable in rank logic with characteristics Ω iff W is an H-space and P_Y ⊆ Ω. Written proof, not independently audited. [Package](FiniteHSpaceExtensionPrimeSpectra/)
<!-- finite-hspace-prime-spectra-20261207:end -->


<!-- encoding-packing-corollaries-20261207:start -->
### EncodingAndPackingCorollaries
Corollaries of Hexagon 2612.00621, 2612.00653, 2612.00667: sharp size c(n)+1 for ExactlyOne CNF encodings whose wide clauses are positive (routine transfer), no 2-CNF for AtMost-k (2 ≤ k < n), random indel/Levenshtein distance constants < 0.3998, and, conditional on the Koana–Kumabe–Nederlof set-cover theorem, 2^{o(n)} algorithms for Latin transversals, partial Latin square / Sudoku completion and bounded-rank list hypergraph edge colouring. Written proof, not independently audited. [Package](EncodingAndPackingCorollaries/)
<!-- encoding-packing-corollaries-20261207:end -->


<!-- fricke-twists-x017-hasse-20261207:start -->
### FrickeTwistsSeventeenHasseFailures
Fricke twists of X_0(17), using only the quartic model from Hexagon 2612.00656: F factors as a norm from Q(√17), giving an elementary descent over Q(√17) with explicit 2-, 17- and p-adic tests. Infinite families of Hasse principle failures: C_{±17q} for every prime q ≡ 3 (mod 4), q ≡ 2, 8, 9, 15 (mod 17) (Reichardt-type quartic-residue criterion), and prime twists C_q via a Hecke-family criterion. The descent independently proves 33 of the paper's 57 failures, including all five rank-one cases. D = 53 remains open elementarily. Written proof, not independently audited. [Package](FrickeTwistsSeventeenHasseFailures/)
<!-- fricke-twists-x017-hasse-20261207:end -->


<!-- hexagon-nt-corollaries-20261207:start -->
### HexagonNumberTheoryCorollariesDec2026
Three corollaries of recent Hexagon number theory works: exact minimal eventual period b of the last nonzero base-b digit of nⁿ for b = 2^{2^s} (from 2612.00695, proved); Sz(2^k) is a Galois group over every number field for infinitely many odd k (conditional on 2612.00682); bounded runs of 0s / (ℓ−1)s in ℓ-adic expansions of ℓ-adic logarithms (conditional on 2612.00611). Written proof, not independently audited. [Package](HexagonNumberTheoryCorollariesDec2026/)
<!-- hexagon-nt-corollaries-20261207:end -->


<!-- sections-sphere-two-degenerations-20261207:start -->
### SectionsOverTheSphereWithTwoDegenerations
Continuous sections of complex algebraic families of curves over P¹ with at most two degenerate fibres: decidable. Over C* such families are isotrivial (Teichmüller lift + Liouville gives finite-order monodromy), and twisted coset conjugacy with periodic monodromy is decided via quasiconvexity in the hyperbolic quotient. Three or more degenerations and genus ≥ 1 bases remain open. Written proof, not independently audited. [Package](SectionsOverTheSphereWithTwoDegenerations/)
<!-- sections-sphere-two-degenerations-20261207:end -->


<!-- circle-bundle-targets-20261207:start -->
### CircleBundleTargetsOverSurfaceTimesTorus
Circle bundles N_k over Σ × T^{2k} with Euler class [Σ] + ω: for even k the self-map degree set is exactly {0, 1} (aspherical, inflexible, chiral targets in dimensions 7, 11, …); circle-bundle sources give finite one-signed degree sets into N_k, nilmanifold sources into Dyer-type nilmanifolds at most {0, c}, so these source classes cannot assemble Z_{≤1}, which remains open. Extends Neofytidis–Sun–Tian–Wang–Wang (arXiv 2505.16285). Written proof, not independently audited. [Package](CircleBundleTargetsOverSurfaceTimesTorus/)
<!-- circle-bundle-targets-20261207:end -->


<!-- algebraic-fields-h10-spectrum:start -->
### AlgebraicFieldsHilbertTenthSpectrum
Hilbert's tenth problem over algebraic extensions K of Q, located relative to Root(K) (one-variable integer polynomials with a root in K). Envelope: Root(K) ≤ H10(K) ≤ Root(K)′, with equal enumeration degrees; the bound fails for non-algebraic fields (function fields of products of conics). One truth-table functional computes H10 from Root on every PAC field, and among algebraic fields it is correct exactly on the PAC ones. Every Turing degree is the degree of H10 of an algebraic PAC field. H10 ≡ Root holds on a comeager and Haar-conull set of fields; the exceptional set is meagre and null, and contains Q assuming Bhargava–Burungale (arXiv 2611.16130). Intermediate degrees and the top of the interval above non-computable degrees are open. Written proof, not independently audited. [Package](AlgebraicFieldsHilbertTenthSpectrum/)
<!-- algebraic-fields-h10-spectrum:end -->


<!-- h10-field-invariants-map:start -->
### HilbertTenthFieldInvariantsMap
Implication map among seven field properties often expected to separate decidable from undecidable Hilbert's tenth problem: large, existentially closed in K((t)), all abelian varieties of infinite rank, no Diophantine proper subfield, Z not Diophantine, subfield avoidance, and H10 reducible to root data. Each arrow is proved, refuted by an explicit field, or marked open. New write-ups: a trace law (plain H10 cannot see a regular extension of a large field); an explicit non-large field with every rank infinite, a Diophantine copy of C and decidable H10; a rank-exponent obstruction showing rank-stability definitions of Z cannot work in a perfect large field (sharp: fails for F_p((t))). Assuming Bhargava–Burungale (arXiv 2611.16130), Q((t)) has every bigness property and still has undecidable H10, so no property in the list implies relative decidability. Written proof, not independently audited. [Package](HilbertTenthFieldInvariantsMap/)
<!-- h10-field-invariants-map:end -->


<!-- pell-entire-functions-20261207:start -->
### PellEquationsOverEntireFunctions
Classifies all entire solutions of a^2 − d(z) b^2 = 1 for square-free d of degree m: a group {±1} × O(C) × Z^{m−1}, the integers being winding numbers, with signs at the roots of d giving G/G^2 ≅ {±1}^m. Consequences: twisted-torus components of any system are decidable over O(C), so in fibre dimension ≤ 1 Hilbert's tenth problem over entire functions reduces to polynomial points on hyperbolic curves; evaluation and divisibility provably cannot turn the winding numbers into integers. Written proof, not independently audited. [Package](PellEquationsOverEntireFunctions/)
<!-- pell-entire-functions-20261207:end -->


<!-- tame-fields-h10-transfer:start -->
### TameFieldsHilbertTenthTransfer
One transfer theorem for the decidable side of Hilbert's tenth problem over fields. For a pseudo-S-closed field K of characteristic 0 (local-global principle relative to orderings and rank-one p-adic valuations at finitely many primes; includes PAC, PRC, PpC, real closed, p-adically closed, totally S-adic fields), H10(K) is truth-table equivalent to its local data: the algebraic part together with the places of the algebraic part lying under the local closures. The local coordinate is independent: for every set C of primes there is a PRC (hence large) field with computable root data and H10 of the Turing degree of C. Henselian towers, intermediate fields and function fields over a large bottom field have the H10 of the bottom. H10(Q((t))) is Turing equivalent to H10(Q) but not equal to it. With inseparable constants, root data does not determine H10 of a PAC field. Written proof, not independently audited. [Package](TameFieldsHilbertTenthTransfer/)
<!-- tame-fields-h10-transfer:end -->


<!-- positive-transitive-lp-20261207:start -->
### PositiveTransitiveOperatorsOnLp
Positive transitive operators on Lᵖ: adapting the construction of Hexagon 2612.00658 to every 1 ≤ p < ∞ (all steps re-derived; one averaging step redone with L¹ estimates), there is a positive contraction on Lᵖ[0,1] with spectral radius 0 for which every nonzero vector is cyclic. Hence an abstract Lᵖ-space carries a positive quasinilpotent operator without nontrivial closed invariant subspaces iff it is separable and atomless. Written proof, not independently audited. [Package](PositiveTransitiveOperatorsOnLp/)
<!-- positive-transitive-lp-20261207:end -->


<!-- atom-obstructions-transitive-20261207:start -->
### AtomObstructionsForPositiveTransitiveOperators
Constraints at an atom for positive transitive operators on Banach lattices: strengthened atom lemma (no quasinilpotence needed), invariant closed ideals for operators locally quasinilpotent at a positive vector, r_ess = r for positive transitive operators, and an explicit block-form inequality at the atom; rank-one couplings of ρI + Q to an atom are never transitive. The ℓ² (Abramovich–Aliprantis–Burkinshaw) and L²[0,1] ⊕ C cases remain open. Written proof, not independently audited. [Package](AtomObstructionsForPositiveTransitiveOperators/)
<!-- atom-obstructions-transitive-20261207:end -->


<!-- homogeneous-germs-plane-20261207:start -->
### HomogeneousGermProblemsInThePlane
For polynomial systems invariant under a positively weighted scaling, C^k germ solvability at 0 ∈ Rⁿ is equivalent to solvability on the weighted unit sphere (given a weight condition for k ≥ 1). In the plane the sphere is a nonsingular curve, so these germ problems are decidable. The known undecidable construction for n ≥ 3 lies in this class, which gives a decidable/undecidable dichotomy at n = 2 versus n ≥ 3 inside it. General plane germ problems remain open. Written proof, not independently audited. [Package](HomogeneousGermProblemsInThePlane/)
<!-- homogeneous-germs-plane-20261207:end -->


<!-- hyperbolic-polynomial-sections-20261207:start -->
### PolynomialSectionsOfHyperbolicCurveFamilies
Polynomial solutions lying on a hyperbolic curve family over Q̄(z) have computably bounded degree (effective Mordell on an étale genus ≥ 2 cover in the non-isotrivial case, Riemann–Hurwitz in the isotrivial case), so their existence is decidable. Combined with the classification of entire solutions and of entire Pell solutions, Hilbert's tenth problem over entire functions is decidable for systems whose generic fibre has dimension ≤ 1, conditional on cited effective theorems. Written proof, not independently audited. [Package](PolynomialSectionsOfHyperbolicCurveFamilies/)
<!-- hyperbolic-polynomial-sections-20261207:end -->


<!-- finite-degree-surface-torus-bundles-20261207:start -->
### FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles
Circle bundles over Σ_g × T^{2k} with Euler class m[Σ] + ω₀ (including the inflexible chiral targets N_k) have a finite mapping degree set from every closed source manifold. This extends Brooks–Goldman finiteness from k = 0. The torus directions are made rigid by the surface factor (pointwise identities U∧U = 0, W^{k+1} = 0), and the hyperbolic directions reduce to Seifert-volume rigidity on 3-dimensional slices. Consequently Z_{≤1} cannot be a degree set into these targets for any source. Written proof, not independently audited. [Package](FiniteDegreeSetsIntoSurfaceTimesTorusCircleBundles/)
<!-- finite-degree-surface-torus-bundles-20261207:end -->


<!-- h10-residue-cores:start -->
### HilbertTenthResidueCores
How undecidability of Hilbert's tenth problem is inherited between fields. Algebraic parameters can be removed from existential theories; hardness goes down along extensions generated by algebraic elements, and going up fails for an explicit quadratic extension. Plain H10 of k(V) equals that of k when V(k) is dense. Residue-core reduction: if a field L contains a number field F and has a valuation with residue field F, then H10(F) reduces to H10(L) (many-one via the Anscombe–Fehm formula when F has no embedded residue, proved here for number fields with a real place; Turing in general via projective varieties). Assuming Bhargava–Burungale (arXiv 2611.16130): H10 is undecidable for Q((t)), every field between Q and Q((t)), and every finitely generated field Q(V) with a smooth rational point, although Z is not Diophantine in Q((t)). Open: number fields other than Q, the pointless conic function field, plain H10 of F_p(t). Written proof, not independently audited. [Package](HilbertTenthResidueCores/)
<!-- h10-residue-cores:end -->


<!-- product-pell-lucas-branches-20261207:start -->
### ProductPellLucasBranches
Decides the product × Pell sub-stratum pq = t or pq = r, r² − dt² = 1 of three-product systems for every non-square d and every congruence condition with p, q units. On the t-branch the product adds no obstruction beyond the Pell torus itself; on the r-branch the only obstruction is an explicit 2-adic Kummer condition (odd primes never obstruct), computable via Schinzel's bound on abelian entanglement, recovering the earlier d = 2 result. Written proof, not independently audited. [Package](ProductPellLucasBranches/)
<!-- product-pell-lucas-branches-20261207:end -->


<!-- h10-over-fields-laws:start -->
### HilbertTenthOverFieldsLaws
Synthesis: is there an intrinsic attribute of a field that decides Hilbert's tenth problem? No single cutoff exists; instead three mechanisms (transparency under existentially invisible extensions, local-global transfer to algebraic plus local data, inheritance of hardness from a number field residue core) and three independent coordinates (algebraic part, local part, residue cores) account for the known decidable and undecidable fields. Includes the envelope Root ≤ H10 ≤ Root′ for algebraic fields, genericity of the decidable-relative-to-Root case, a table of what largeness, infinite ranks and non-Diophantine Z do and do not imply, and the residual open cases (number fields, Q^ab, F_p(t)). Summary of four companion packages; written proofs, not independently audited. [Package](HilbertTenthOverFieldsLaws/)
<!-- h10-over-fields-laws:end -->


<!-- two-cnf-direct-sum-20261207:start -->
### TwoCNFDirectSumAtMostOne
2-CNF encodings of disjoint constraints: for majority-closed relations on disjoint inputs with no constant coordinate, the minimum 2-CNF size of the product is exactly the sum of the individual minima, however auxiliaries are shared. With Hexagon 2612.00621: AtMostOne on disjoint groups needs Σ c(n_g) ≥ Σ(2n_g + 4√n_g − ln n_g − 51) clauses; ExactlyOne with positive long clauses needs Σ(c(n_g)+1), tight. Written proof, not independently audited. [Package](TwoCNFDirectSumAtMostOne/)
<!-- two-cnf-direct-sum-20261207:end -->


<!-- homotopy-counts-fibrewise-20261207:start -->
### HomotopyCountsAndFibrewisePrimeSpectra
Extends FiniteHSpaceExtensionPrimeSpectra: in the finite H-space case the number of homotopy classes of extensions is |[X/A, W]_*|, independent of f, divisible only by primes in P_Y; fibrewise H-space stages have strictly cyclic idempotent fibrewise polymorphisms of every arity coprime to m_F, with prime spectrum ⊆ P_F (equality under a sphere-detection hypothesis). Rank-logic definability of the counts and of fibrewise lifting is conditional on Hexagon 2612.00692 / 2612.00676. Written proof, not independently audited. [Package](HomotopyCountsAndFibrewisePrimeSpectra/)
<!-- homotopy-counts-fibrewise-20261207:end -->


<!-- conjugation-rack-recognition-20261207:start -->
### ConjugationRackRecognition
Recognising braid-equation solutions from skew braces (Hexagon 2612.00662) in the case of trivial left actions, i.e. deciding whether a rack is the conjugation rack of a group on the same set: exact criterion via Hom(H_2(Q;Z), Z), decidable in quasi-polynomial time n^{O(log² n)} (so not NP-complete unless NP ⊆ QP) and polynomial when gcd(k, |H_2(Q)|) = 1. Written proof, not independently audited. [Package](ConjugationRackRecognition/)
<!-- conjugation-rack-recognition-20261207:end -->


<!-- planar-stellar-certificates-20261207:start -->
### PlanarStellarCertificates
Extends StellarCertificatesForPLProblems: an embeddable graph with n vertices and m edges has a stellar certificate of planarity of length ≤ n + 2(3n+3)(2^m − 1) (elementary); dimension 1 is linear. Polynomial bounds and lower bounds remain open. Written proof, not independently audited. [Package](PlanarStellarCertificates/)
<!-- planar-stellar-certificates-20261207:end -->


<!-- product-threshold-sign-savings-20261207:start -->
### ProductThresholdSignSavings
Three of the 19 hand-imposed positivity conditions on Sun's universal quadratic system are redundant or mergeable (one follows from the equations, one is removed by a sign symmetry, three merge into an interval product). This lowers the conditional undecidability thresholds to H_n for n >= 99 products (was 107), Q_k for k >= 51 quadrics (was 54) and CP^2 extension with 39 top cells (was 40); also, two products in the straight-line model cannot define N. Written proof, not independently audited. [Package](ProductThresholdSignSavings/)
<!-- product-threshold-sign-savings-20261207:end -->


<!-- exponentials-torus-fibres-20261207:start -->
### ExponentialsAndTorusFibresOverEntireFunctions
Hilbert's tenth problem over entire functions of one variable. If the family (c, e^{cz}) is Diophantine, then the integers are Diophantine and the problem is undecidable, because (e^z − 1) divides (e^{cz} − 1) exactly when c is an integer. Polynomial systems in units collapse to constant solutions in every fibre dimension, by Borel's theorem with rational coefficients. Witnesses built from split tori, lines or rank-one twisted tori can never pin down a single transcendental function, so any definition of the exponential family needs rigid witnesses of transcendence degree at least two on non-torus fibres. Written proof, not independently audited. [Package](ExponentialsAndTorusFibresOverEntireFunctions/)
<!-- exponentials-torus-fibres-20261207:end -->


<!-- space-curves-ck-20261207:start -->
### DifferentiableFunctionsOnSpaceCurves
A fibre-jet criterion for C^k extension from a real algebraic curve in any R^N: the transverse jets along each half-branch are unknowns subject to pointwise o-conditions, and Puiseux expansions supply smoothness along the curve. Consequently Hilbert's tenth problem for C^k germs and for C^k(X) is decidable for every real algebraic space curve, removing the planarity assumption of the earlier package. Written proof, not independently audited. [Package](DifferentiableFunctionsOnSpaceCurves/)
<!-- space-curves-ck-20261207:end -->


<!-- free-three-product-systems-20261207:start -->
### FreeThreeProductSystemsDecidable

Three product constraints over Z with six independent argument forms (e.g. pq = ψ_1, rt − uv = ψ_2 with ψ_j affine in all six) are decidable. Proof by fibring over one argument with a Dirichlet-prime fibre value and strong approximation on the rank-4 quadric fibres (Colliot-Thélène–Xu), plus elementary CRT arguments for the two fully degenerate sub-cases; a hard H_3 instance, if any, must have a linear relation among its arguments. Written proof, not independently audited. [Package](FreeThreeProductSystemsDecidable/)
<!-- free-three-product-systems-20261207:end -->


<!-- sections-finite-monodromy-20261207:start -->
### SectionsWithFiniteMonodromyOverCurves
Continuous sections of relative-dimension-one algebraic families over a curve reduce to one equation in the quotient of the total-space group by the centraliser of the fibre group. With finite monodromy this quotient is virtually free or virtually a surface group, and the Dahmani–Guirardel algorithm decides section existence over any base curve with any number of degenerate fibres (finiteness of monodromy is itself decidable; it holds automatically over elliptic bases without degenerations). Infinite monodromy remains open. Written proof, not independently audited. [Package](SectionsWithFiniteMonodromyOverCurves/)
<!-- sections-finite-monodromy-20261207:end -->


<!-- pell-order-four-20261207:start -->
### ProductPellOrderFourDescentObstruction
The mod-16 integral Hasse failures of the product x Pell instance pq = r, r^2 - 2t^2 = 1, 4 | t, p = a mod m (a = +-7 mod 16), invisible to quaternion algebras, are explained by an order-4 cyclic class built from Q(zeta_16)^+ on the two mu_2-descent torsors carrying all integral points. The earlier quaternion class (r+1, p) is shown to be transcendental, so both obstructions are transcendental integral Brauer-Manin obstructions; whether the obstruction exists on the original surface without descent is left open. Written proof, not independently audited. [Package](ProductPellOrderFourDescentObstruction/)
<!-- pell-order-four-20261207:end -->


<!-- smooth-singular-curves-20261207:start -->
### SmoothFunctionsOnSingularCurves

On every real algebraic curve in R^N, with arbitrary singularities including tangent branches, a function is a C^∞ restriction iff it is a C^k restriction for every k; the C^∞ criterion is a pure jet condition, via a fully proved flat-extension lemma. Consequently a polynomial system is C^∞-solvable iff it is C^k-solvable for one computable k ≥ k₀, and C^∞, C^ω and Nash germ problems coincide at every point, while the global C^∞ and C^ω problems already differ on the line. Written proof, not independently audited. [Package](SmoothFunctionsOnSingularCurves/)
<!-- smooth-singular-curves-20261207:end -->


<!-- cubic-forms-four-products-20261207:start -->
### CubicFormsNeedFourProducts
Any degree-3 polynomial computed by a straight-line program with three products (additions free) has a cubic part with a rational linear factor; the reachable cubic parts are exactly L·(aℓ₁ℓ₂ + bℓ₃ℓ₄). Hence sums of three cubes need four products among straight-line encodings, so the known H_4 encoding is optimal there; encodings with genuine product equations remain open. A side remark narrows defining N with two products to the exact-rank-one case. Written proof, not independently audited. [Package](CubicFormsNeedFourProducts/)
<!-- cubic-forms-four-products-20261207:end -->


<!-- smooth-holomorphic-germ-20261207:start -->
### SmoothSectionsHolomorphicGermCriterion
Hilbert's tenth problem with constant z over smooth and real-analytic functions of one complex variable. Local solvability at a point is the same for smooth, real-analytic, holomorphic and formal germs, with the same branch classes (Taylor series in z and z-bar, then Artin approximation). This gives a necessary criterion (HG), shown decidable. HG is also sufficient for generically smooth systems; for all systems, sufficiency is conditional on a stratified smoothing lemma. Written proof, not independently audited. [Package](SmoothSectionsHolomorphicGermCriterion/)
<!-- smooth-holomorphic-germ-20261207:end -->


<!-- pell-winding-numbers-20261207:start -->
### WindingNumbersOfEntirePellSolutions

Entire solutions of a² − d(z)b² = 1 carry integer winding numbers; this package proves that any Diophantine definition over O(C) whose auxiliary unknowns have transcendence degree ≤ 1 contains, with each transcendental solution, a full coset of winding numbers, so neither the identity component ±exp(wO) nor any multiplicative relation on winding numbers can be defined that way. It also shows that defining the constant-exponent family {e^{cw}} for d = z² − 1 would make Z Diophantine and Hilbert's tenth problem over entire functions undecidable. Written proof, not independently audited. [Package](WindingNumbersOfEntirePellSolutions/)
<!-- pell-winding-numbers-20261207:end -->


<!-- twisted-tori-points-20261207:start -->
### PolynomialPointsOnTwistedTori
Polynomial points on a non-split norm-one torus a^2 - d(z)b^2 = 1 over Qbar(z), cut out by any affine model, form a computable finite union of cosets in the group of norm-one S-units: the jet conditions at bad points are t-adic balls, hence semilinear in the exponents, not Skolem-type. Their existence is decidable, and with the cited hyperbolic-component inputs H10 over C[z] is decidable for systems with generic fibre of dimension at most one, so Denef-type undecidability needs fibre dimension two. Written proof, not independently audited. [Package](PolynomialPointsOnTwistedTori/)
<!-- twisted-tori-points-20261207:end -->


<!-- mixed-euler-circle-bundles-20261207:start -->
### MixedEulerClassCircleBundlesDegreeDichotomy
For circle bundles N over Σ_g × T^{2k} with Euler class e = m[Σ] + ω₀ + (mixed term) and ω₀ nondegenerate, the top power e^{k+1} decides degree sets: if e^{k+1} ≠ 0 then D(M,N) is finite for every source M (modulo Brooks–Goldman), and if e^{k+1} = 0 explicit shear-and-scale self-maps give infinitely many self-degrees. Consequently no such bundle realises Z_{≤1} as a mapping degree set. Written proof, not independently audited. [Package](MixedEulerClassCircleBundlesDegreeDichotomy/)
<!-- mixed-euler-circle-bundles-20261207:end -->


<!-- twisted-tori-cosets-20261207:start -->
### EntireSectionsOfTwistedToriAreCosets

For every algebraic torus over C(z), split or twisted and of any rank, the Zariski closure of an entire section is a C(z)-coset of a subtorus (a Borel theorem on finite ramified coverings plus Galois descent and Steinberg's theorem). Consequently Diophantine definitions over the entire functions whose witnesses lie on tori are never rigid and cannot define the exponential set {(c, e^{cz})}; decidability of entire points on cosets of rank ≥ 2 twisted tori stays open. Written proof, not independently audited. [Package](EntireSectionsOfTwistedToriAreCosets/)
<!-- twisted-tori-cosets-20261207:end -->


<!-- continuous-germs-plane-20261207:start -->
### ContinuousGermProblemsInThePlane
Hilbert's tenth problem for germs at 0 in R^2 of continuous functions is decidable. The missing radial triviality comes from Coste's triviality theorem for semialgebraic families of functions (one-dimensional target), and the limit at the apex is handled by a shrinking tube parameter with the radius small compared with the tube. Together with undecidability for n >= 3 this settles the continuous germ dichotomy; semialgebraic witnesses suffice. Written proof, not independently audited. [Package](ContinuousGermProblemsInThePlane/)
<!-- continuous-germs-plane-20261207:end -->


<!-- two-product-positivity-20261207:start -->
### TwoProductPositivityGenericCase
Shows that a system with two product constraints and one genuine equation on the product values cannot have projection exactly N when the four factors of that equation are linearly independent: through each integer point of the quadric there are integral lines on which the output is affine, and vanishing of all slopes forces finitely many values. Together with earlier results this leaves only rank ≤ 3 genuine equations (squares, shared factors) as possible two-product definitions of N. Written proof, not independently audited. [Package](TwoProductPositivityGenericCase/)
<!-- two-product-positivity-20261207:end -->


<!-- split-group-rigid-20261207:start -->
### SplitGroupActionsAndRigidEntireWitnesses
Over the ring of entire functions, any witness whose Zariski closure over C(z) carries G_a- or G_m-actions moving a coordinate can be deformed with fixed jets, so rigid coordinates lie in a split-group invariant ring. This excludes Danielewski surfaces x^n y = p(z,w), Koras–Russell threefolds, toric varieties and constant semi-abelian fibres as routes to a Diophantine definition of the exponential set {(c, e^{cz})}; non-isotrivial semi-abelian fibres and the main question stay open. Written proof, not independently audited. [Package](SplitGroupActionsAndRigidEntireWitnesses/)
<!-- split-group-rigid-20261207:end -->


<!-- product-pell-non-lucas-20261207:start -->
### ProductPellNonLucasBranches
For pq = alpha r + beta t on r^2 - d t^2 = 1 with residue conditions, in the non-Lucas case (the ideal (beta + alpha sqrt d) not Galois-stable), the only obstruction is a computable 2-adic Kummer condition on the pair (epsilon, omega = g'/g) and the 2-adic class of the index: it is proved necessary unconditionally and sufficient under an Artin-type hypothesis expected from GRH, giving a decision procedure that always certifies unsolvability. Written proof, not independently audited. [Package](ProductPellNonLucasBranches/)
<!-- product-pell-non-lucas-20261207:end -->


<!-- ternary-fibres-h3-20261207:start -->
### ThreeProductTernaryFibresDecidable
Decides the main stratum of three-product systems with one linear relation among the six arguments, where fibres are affine quadrics in three variables with a genuine Brauer–Manin obstruction. Fibres are chosen over Dirichlet primes so that an auxiliary prime divides the fibre discriminant to an odd power; there the Brauer class takes both local values, so Colliot-Thélène–Xu strong approximation applies. The constant-splitting-field case remains open. Written proof, not independently audited. [Package](ThreeProductTernaryFibresDecidable/)
<!-- ternary-fibres-h3-20261207:end -->


<!-- pell-surface-brauer-20261207:start -->
### ProductPellSurfaceBrauerGroupInsufficient
Computes the full Brauer group of the product × Pell surface p²q² − 2t² = 1: the geometric part is Q/Z with Galois invariants Z/2 (the transcendental quaternion class), and the algebraic part comes from the Pell torus plus one class split by Q(√−2). An adelic point over the trivial Pell solution is orthogonal to the whole Brauer group whenever a ≡ ±1 mod gcd(m, 8), so the mod-16 integral Hasse failures such as I(7, 16) are not Brauer–Manin on the surface and need descent (étale Brauer–Manin). Written proof, not independently audited. [Package](ProductPellSurfaceBrauerGroupInsufficient/)
<!-- pell-surface-brauer-20261207:end -->


<!-- pell-tori-products-20261207:start -->
### ProductsOfPellToriOverPolynomialRings
Over C[z], a product of r copies of the Pell torus a² − (z² − 1)b² = 1 linked by the single condition (z − 1) | P(b_1, …, b_r) has a polynomial point iff P has an integer zero (via Denef's b_n(1) = n). Hence H10 over C[z] is undecidable already in generic fibre dimension 11, and deciding products of two tori is at least as hard as deciding integer points on affine plane curves, while a single torus is decidable. Written proof, not independently audited. [Package](ProductsOfPellToriOverPolynomialRings/)
<!-- pell-tori-products-20261207:end -->


<!-- smooth-fibre-dim-one-20261207:start -->
### SmoothSolutionsFibreDimensionOne
Proves the stratified smoothing lemma needed for sufficiency of the holomorphic-germ criterion when the generic fibre has dimension at most one (singular, reducible fibres allowed). Every change of stratum is then a passage through a branch point that moves holomorphically with z, which a section can leave along a normalisation branch with a flat radial factor. Consequently Hilbert's tenth problem over smooth functions of one complex variable (constant z) is decidable for systems with generic fibre dimension at most one. Written proof, not independently audited. [Package](SmoothSolutionsFibreDimensionOne/)
<!-- smooth-fibre-dim-one-20261207:end -->


<!-- real-analytic-sections-20261207:start -->
### RealAnalyticSectionsHolomorphicGermCriterion
For Hilbert's tenth problem over real-analytic functions of one complex variable, a dilatation chart turns each atypical fibre into a polydisc, so the holomorphic-germ criterion becomes sufficient: for systems whose horizontal components are generically smooth, real-analytic solvability is equivalent to the criterion for some component and is decidable, and generically smooth systems do not separate real-analytic from smooth solvability. For arbitrary systems the criterion is sandwiched between a resolution version (sufficient) and the component version (necessary). Written proof, not independently audited. [Package](RealAnalyticSectionsHolomorphicGermCriterion/)
<!-- real-analytic-sections-20261207:end -->


<!-- sections-infinite-monodromy-20261207:start -->
### SectionsOfCurveFamiliesWithInfiniteMonodromy
Continuous sections of algebraic curve families over projective curves with infinite monodromy. Local monodromies have Teichmüller translation length 0, so convex cocompact monodromy forces periodic local monodromy and a compact hyperbolic base orbifold; non-negative orbifold Euler characteristic forces finite monodromy. A central meridian obstruction built from the local tube data extends the Baykur–Hamada point-pushing obstruction to continuous sections and arbitrary degenerations, giving a two-sided semi-algorithm; decidability itself stays open. Written proof, not independently audited. [Package](SectionsOfCurveFamiliesWithInfiniteMonodromy/)
<!-- sections-infinite-monodromy-20261207:end -->


<!-- circle-bundles-classification-20261207:start -->
### CircleBundlesOverSurfaceTimesTorusDegreeClassification
Complete classification of circle bundles over a hyperbolic surface times a torus by degree-set finiteness: D(M,N) is finite for every source iff the torus part of the Euler class is nondegenerate and its top power is nonzero; in every other case (including all degenerate torus parts) shear-and-scale maps give self-maps of unbounded degree. Consequently no such bundle realises the set of integers at most 1 as a mapping degree set; partial extension to products of two surfaces times a torus. Written proof, not independently audited. [Package](CircleBundlesOverSurfaceTimesTorusDegreeClassification/)
<!-- circle-bundles-classification-20261207:end -->


<!-- continuous-germs-surface-singularities-20261207:start -->
### ContinuousGermProblemsOnSurfaceSingularities
Hilbert's tenth problem for germs of continuous functions at any point of a semialgebraic set of local dimension at most 2 (cone vertices, crossing sheets, umbrellas) is decidable, via the local conic structure and a graph-valued triviality lemma for families of maps onto the link. Together with the cone construction transported by an integer projection, this gives a local dimension dichotomy: decidable at points of local dimension at most 2, undecidable at nonsingular points of dimension at least 3. Written proof, not independently audited. [Package](ContinuousGermProblemsOnSurfaceSingularities/)
<!-- continuous-germs-surface-singularities-20261207:end -->


<!-- entire-points-tori-local-global-20261207:start -->
### EntirePointsOnTwistedToriLocalGlobal
For every algebraic torus over C(z), of any rank and split or twisted, an integral model has an entire point iff it has local points at its finitely many bad points, and local jets can be matched to any order: there is no global parity law. Hence entire points on cosets of twisted tori of every rank are decidable, and systems on subvarieties of tori reduce to S-unit points of quotient tori plus local conditions. Written proof, not independently audited. [Package](EntirePointsOnTwistedToriLocalGlobal/)
<!-- entire-points-tori-local-global-20261207:end -->


<!-- product-pell-nonlucas-bad-primes-20261207:start -->
### ProductPellNonLucasBadPrimes
Removes the saturation assumption (all primes of 2d·N(g) dividing the modulus) from the non-Lucas product × Pell criterion. Valuations of the term sequence at bad primes are constant or a single congruence class in the index, so their contribution is periodic and computable. Necessity holds unconditionally, sufficiency holds under the same Artin-type hypothesis as before, and it holds unconditionally when bad primes alone suffice. Written proof, not independently audited. [Package](ProductPellNonLucasBadPrimes/)
<!-- product-pell-nonlucas-bad-primes-20261207:end -->


<!-- fricke-twists-quartic-descent-20261207:start -->
### FrickeTwistsSeventeenQuarticFieldDescent
Extends FrickeTwistsSeventeenHasseFailures: a full 2-descent for Fricke twists C_d of X_0(17) over the quartic root field L = Q(√17, √(4−√17)) of F (class number 1), whose new 2-adic condition reduces by reciprocity to Legendre symbols mod 47. Hand proof that C_53(Q) = ∅; the proved criterion, evaluated by an included C++ check, rules out 14 more twists from Hexagon 2612.00656, so 48 of its 57 failures now have elementary proofs. Nine twists (D = 268, 604, 716, 977, 1016, 1577, 1597, 1852, 1868) pass the 2-descent; if empty, their Jacobian's Sha contains (Z/4)². Written proof, not independently audited. [Package](FrickeTwistsSeventeenQuarticFieldDescent/)
<!-- fricke-twists-quartic-descent-20261207:end -->


<!-- twisted-forms-witnesses-20261207:start -->
### TwistedFormsAndRigidEntireWitnesses
For Hilbert's tenth problem over entire functions, actions of arbitrary (possibly non-split) connected algebraic groups over C(z) move witnesses with fixed jets, which rules out all forms of affine homogeneous spaces and twisted affine quadrics as carriers of rigid exponential witnesses. Twisted Danielewski surfaces u^2 - d(z)v^2 = p(z,w) with squarefree d, whose split symmetries do not descend, are ruled out by a norm-splitting argument on the double cover t^2 = d(z). Written proof, not independently audited. [Package](TwistedFormsAndRigidEntireWitnesses/)
<!-- twisted-forms-witnesses-20261207:end -->


<!-- pell-exponential-links-20261207:start -->
### PellExponentialLinksOverPolynomialRings
The least generic fibre dimension in which Hilbert's tenth problem over C[z] is undecidable is at most the least undecidable number of integer unknowns over Z: 11 unconditionally, 9 conditional on a 2026 preprint of Z.-W. Sun. Scaled Pell tori a^2 - z(z - beta)b^2 = 1 let one impose Pell-exponential links between torus indices with no extra fibre dimension, while a rank bound shows that each fibre dimension carries at most one free integer. Written proof, not independently audited. [Package](PellExponentialLinksOverPolynomialRings/)
<!-- pell-exponential-links-20261207:end -->


<!-- three-product-ternary-real-place-20261207:start -->
### ThreeProductTernaryRealPlace
For the three-product stratum γpq = L(x) + c₁, Q₃(x) = αp + βq + c with ternary quadric fibres, in the constant-splitting-field case h = q^j ρ w², the Brauer–Manin obstruction disappears whenever j is odd or −dρ < 0. The sign of the fibre parameter makes the splitting field imaginary, and the real two-sheeted fibre then carries both Brauer values. These instances are decidable by a purely local criterion. Only the real quadratic constant-field case remains open. Written proof, not independently audited. [Package](ThreeProductTernaryRealPlace/)
<!-- three-product-ternary-real-place-20261207:end -->


<!-- second-sections-nodal-elliptic-20261207:start -->
### SecondSectionsOfNodalEllipticSurfaces
Every nodal Weierstrass elliptic surface over P^1, of any degree N, has a smooth section disjoint from its zero section, so the family of once-punctured fibres has a continuous section despite infinite monodromy. The proof writes down an explicit nodal surface with an integral holomorphic section and transports it through the connected space of nodal Weierstrass data. Any such section has class O + N F + v with v orthogonal to O and F and v^2 = -2N, and for very general surfaces of degree at least 2 it is necessarily non-holomorphic. Written proof, not independently audited. [Package](SecondSectionsOfNodalEllipticSurfaces/)
<!-- second-sections-nodal-elliptic-20261207:end -->


<!-- smooth-all-fibre-dims-20261207:start -->
### SmoothSolutionsAllFibreDimensions
Stratified smoothing (Lemma R) for sections of algebraic families over the complex line is proved in every fibre dimension, by trading a continuous section for one of an auxiliary curve-fibred subfamily that is connected inside each fibre component and applying the fibre-dimension-one smoothing. Consequently a system over Q̄[z] is solvable in smooth functions of one complex variable iff the holomorphic-germ criterion holds, and Hilbert's tenth problem over C^∞(C) with the constant z is decidable. Written proof, not independently audited. [Package](SmoothSolutionsAllFibreDimensions/)
<!-- smooth-all-fibre-dims-20261207:end -->


<!-- two-products-naturals-20261207:start -->
### TwoProductsCannotDefineTheNaturals
Closes the last case of the two-product threshold: one genuine equation whose four factors have rank at most 3 (squares, shared factors, Pell and definite shapes). A common null direction of two factors makes constraint and output linear in one coordinate, which reduces everything to a core quadric sk = bv² + c. There, polynomial families, lattice-orbit directions, divisor-bound counting and a quadratic-character sieve show the projection contains a negative or has density 0. With the earlier packages this gives τ_+ = 3. Written proof, not independently audited. [Package](TwoProductsCannotDefineTheNaturals/)
<!-- two-products-naturals-20261207:end -->


<!-- cuspidal-fibre-sections-20261207:start -->
### SectionsThroughCuspidalFibres
Every Weierstrass elliptic surface over P¹ with an additive fibre (types II through II*) has a continuous section disjoint from the zero section, passing through the cusp. The cusp is unibranch, so its Milnor fibre is the torus minus a disc around the zero section and carries the whole fundamental group; any boundary loop then extends. This covers II* rational surfaces, which have no second holomorphic section. The local set at an I_n fibre is computed; surfaces whose only degenerations are multiplicative stay open. Written proof, not independently audited. [Package](SectionsThroughCuspidalFibres/)
<!-- cuspidal-fibre-sections-20261207:end -->


<!-- real-analytic-decidable-20261207:start -->
### RealAnalyticSolutionsOneComplexVariableDecidable
Hilbert's tenth problem with constant z over real-analytic functions of one complex variable is decidable. A real-analytic solution exists iff some member of a finite computable tree of subvarieties satisfies the regular-part holomorphic-germ criterion. Real-analytic sections always lift to the normalisation, and the germ condition is decided by a sentence over R((r)) (Ax–Kochen–Ershov). The irreducible equation w² = z(y² − z + 1)² satisfies the component criterion but has only smooth, not real-analytic, solutions. Written proof, not independently audited. [Package](RealAnalyticSolutionsOneComplexVariableDecidable/)
<!-- real-analytic-decidable-20261207:end -->


<!-- entire-subvarieties-tori-20261207:start -->
### EntirePointsOnSubvarietiesOfTwistedTori
Existence of entire points on any closed subvariety of an algebraic torus over C(z), of any rank and twist, is decidable. Maximal cosets come from finitely many subtori, and Brownawell–Masser plus maximality bounds the exponents of global units. The remaining constants are handled by elimination and a local–global principle with a prescribed quotient. Hence Hilbert's tenth problem over entire functions is decidable for all systems whose witnesses lie in a torus. Written proof, not independently audited. [Package](EntirePointsOnSubvarietiesOfTwistedTori/)
<!-- entire-subvarieties-tori-20261207:end -->


<!-- continuous-germs-singular-points-20261207:start -->
### ContinuousGermProblemsAtSingularPoints

H10 for germs of continuous functions is undecidable at every point of local dimension at least three of a semialgebraic set, singular or not, so continuous germ problems are decidable exactly when the local dimension is at most two. The proof replaces the round cone of the nonsingular construction by a horn-shaped tube around a Puiseux arc in the good region of a finite projection, using uniquely definable continuous roots as constants. Written proof, not independently audited. [Package](ContinuousGermProblemsAtSingularPoints/)
<!-- continuous-germs-singular-points-20261207:end -->


<!-- instance-profiles-20261207:start -->
### InstanceProfilesOfUndecidableProblems
For a sound theory T and a Sigma_1-complete problem (Hilbert's tenth problem over Z, Q-bar[z], C[z], Q assuming Bhargava–Burungale, product-count fragments, function rings, mapping degree sets), which no-instances does T refute? Explicit T-independent instances exist as soon as the undecidability proof is true (no provability of the reduction needed), and the consistency instance needs only the witness-building half. For problems provably complete in a base theory the profile collapses: (P, refuted part) is effectively inseparable, so all such pairs are computably isomorphic across problems and theories; what remains is a rank of instances up to epsilon_0, the same for every problem. Written proof, not independently audited. [Package](InstanceProfilesOfUndecidableProblems/)
<!-- instance-profiles-20261207:end -->


<!-- hilbert-tenth-function-rings-index-20261207:start -->
### HilbertTenthFunctionRingsAndProductSystemsIndex
Index of 60 packages extending the bilinear undecidability programme: Hilbert's tenth problem over continuous, smooth and real-analytic functions of one complex variable is decidable, entire functions remain open (partial decidability, conditional undecidability route); real C^k on all real algebraic curves decidable; continuous germs decidable iff local dimension ≤ 2; three-product systems partially decided with Brauer–Manin explanations of Hasse failures; thresholds H_n ≥ 99, Q_k ≥ 51; new mapping degree set classes. Written proofs, not independently audited. [Package](HilbertTenthFunctionRingsAndProductSystemsIndex/)
<!-- hilbert-tenth-function-rings-index-20261207:end -->


<!-- h10-degrees-computable-fields-20261207:start -->
### HilbertTenthDegreesOfComputableFields
Post's problem for Hilbert's tenth problem: over computable fields, H10 takes exactly the computably enumerable Turing degrees, realised by algebraic extensions of F_p (via Lang–Weil) and by PAC algebraic fields of characteristic 0. The one-one degrees of H10 over computable fields correspond exactly to the c.e. positive-truth-table degrees. Assuming Bhargava–Burungale, every computably presentable subring of Q has 1-complete H10, so subrings of Q cannot solve Post's problem. Written proof, not independently audited. [Package](HilbertTenthDegreesOfComputableFields/)
<!-- h10-degrees-computable-fields-20261207:end -->


<!-- provable-reductions-20261207:start -->
### ProvableReductionsBetweenUndecidableProblems
Tiers of Sigma_1-complete problems by the logical strength needed to prove their completeness. The tier depends on the defining formula, not the set: the halting set has definitions in every tier {S : S proves Con(T0)}. Natural separation: "F has an integer zero" and "T proves F has an integer zero" are the same set, but any theory proving a many-one reduction from the first to the second proves Con(T). Denef's Pell-torus reduction to polynomial rings is provable in EA but not in IΔ0 (witness growth); conservativity collapses WKL0 to PRA and ACA0 to PA; placement table and a conjecture (special case of Friedman's grand conjecture). Written proof, not independently audited. [Package](ProvableReductionsBetweenUndecidableProblems/)
<!-- provable-reductions-20261207:end -->


<!-- myhill-collapse-diophantine-20261207:start -->
### MyhillCollapseForDiophantineProblems
Every undecidable Diophantine-type problem of this series with a proved Sigma_1 upper bound (H10 over Z, O_K, Q and Z[S^-1] assuming Bhargava–Burungale, C[z], C(t1,t2), R(t), Q((t)), product fragments H_n with n >= 99 conditional on Sun, degree-set membership, C^omega on compact Nash manifolds) is creative and computably isomorphic to the halting set, so no degree tier separates them. Upper bounds are proved by transfer to countable witness rings (Lefschetz, Tarski, Ax–Kochen–Ershov, Artin approximation, Coste–Ruiz–Shiota). For C^0/C^k function rings and for entire functions only a Sigma^1_1 bound is known; Sigma_1 follows from a semialgebraic section principle, which is conjectured. Written proof, not independently audited. [Package](MyhillCollapseForDiophantineProblems/)
<!-- myhill-collapse-diophantine-20261207:end -->


<!-- logical-form-decidability-20261207:start -->
### LogicalFormOfDecidabilityQuestions
Logical form of the open and conditional classification questions about undecidable problems (three-product systems, plane-curve integer points via polynomial rings, germs, entire functions, mapping degree sets): all are Sigma_3/Pi_3 arithmetical or, for function rings, Mostowski- or Shoenfield-absolute (the exponential hypothesis over entire functions is Pi^1_2), so forcing cannot make any of them independent of ZFC. Undecidability of one and the same set is provable in EA under the definition "has a solution" and unprovable in T under "T proves it has a solution"; decidable restrictions with no T-provably correct algorithm exist for every problem. Written proof, not independently audited. [Package](LogicalFormOfDecidabilityQuestions/)
<!-- logical-form-decidability-20261207:end -->


<!-- arithmetical-levels-h10-20261207:start -->
### ArithmeticalLevelsAboveHilbertTenth
Exact arithmetical and Ershov levels for variants of Hilbert's tenth problem. Counting solutions over Z: "exactly k" is d.c.e. and Pi_1-hard, "infinitely many" is Pi_2 and Sigma_1-hard, and the exact levels are tied to finite-fold Diophantine representations; the value-set versions are Pi_2- and D_2-complete unconditionally. Inclusion of Diophantine sets is Pi_2-complete. Questions about mapping-degree sets realise Pi_1 up to Sigma_4, conditional on uniformity of the realisation theorem. Over computable fields, "H10 is decidable" is Sigma_3-complete and "H10 is Turing complete" is Sigma_4-complete. Written proof, not independently audited. [Package](ArithmeticalLevelsAboveHilbertTenth/)
<!-- arithmetical-levels-h10-20261207:end -->


<!-- diophantine-interpretability-20261207:start -->
### DiophantineInterpretabilityBetweenRings
Sorts undecidable rings by positive-existential interpretability (Diophantine models). Listable rings that model Z collapse to one class. Algebraic parameters can be eliminated, so algebraic fields whose H10 does not compute 0' cannot model Z even with parameters. Q((t)) has a parameter-free linked Diophantine model of Z (assuming Bhargava–Burungale) although Z is not a Diophantine subset. An orbit-counting argument shows that R, R(t) and Q((t)) cannot be interpreted in C[z], C(t) or C(t1,t2). Written proof, not independently audited. [Package](DiophantineInterpretabilityBetweenRings/)
<!-- diophantine-interpretability-20261207:end -->


<!-- encoding-spectra-20261207:start -->
### EncodingSpectraOfUndecidableProblems
Generic-case and coarse tiers are not invariants of our undecidable problems: every creative problem (H10 over Z, rings of integers, Q assuming Bhargava–Burungale, product fragments H_n for n ≥ 99 conditional on Sun, degree-set membership) has, for every c.e. set X, a computable bijective encoding agreeing with X off a density-0 set. Explicitly, for every c.e. S ⊆ Z_{>0} the polynomial g = q − (q²+1)P² has positive value set S, so constant-term lines of H10(Z) realise every profile, including creative sets that are absolutely generically undecidable yet coarsely computable. Hard cores in the immunity sense never exist for c.e. problems. Written proof, not independently audited. [Package](EncodingSpectraOfUndecidableProblems/)
<!-- encoding-spectra-20261207:end -->


<!-- galois-sources-20261207:start -->
### GaloisSourcesOfUndecidability
Separates the arithmetic source of undecidability (a Diophantine model of Z) from a Galois source (root sets of PAC fields). For every set X there is a pseudo-finite field F_X with H10 ≡_T X and X ≤_1 H10, whose theory is simple, so it interprets no Z, and in which every bounded fragment of H10 is decidable. For X the halting set this field has the same degree as H10(Z), and H10(Z) one-one reduces to it, yet no algebra-respecting reduction exists. A computable PAC field has H10 computably isomorphic to H10(Z) but is only non-uniformly undecidable. Written proof, not independently audited. [Package](GaloisSourcesOfUndecidability/)
<!-- galois-sources-20261207:end -->


<!-- fixed-shape-generic-20261207:start -->
### GenericDecidabilityAtFixedShape
At a fixed universal shape (degree ≤ d, n > (d−1)2^d integer unknowns) Hilbert's tenth problem is undecidable yet decidable on all but O(1/H) of the polynomials of height ≤ H, by a definiteness test plus finitely many p-adic tests (modulo the inhomogeneous Birch theorem, quoted). Product systems with n products are generically decidable at every shape with k = s − r ≥ 3n (a congruence test, unconditional) or k ≤ n, although undecidable at such shapes for n ≥ 99 (conditional on Sun); the band n < k < 3n is open. The undecidability locus — the smallest Zariski-closed set off which a fixed-shape problem is decidable — is a cone invariant under integral affine substitutions, contains every universal constant-term line, and lies in the top-form discriminant locus. Written proof, not independently audited. [Package](GenericDecidabilityAtFixedShape/)
<!-- fixed-shape-generic-20261207:end -->


<!-- thresholds-fragments-20261207:start -->
### UndecidabilityThresholdsOfFragmentFamilies
Defines undecidability, completeness and template thresholds for graded families of Diophantine-type problems. Proves monotonicity laws, including the sharp base-dimension threshold for continuous germs, a Myhill collapse above the completeness threshold, and transfer of finite thresholds along linked Diophantine models of Z. Constructs a field in which every fragment of degree at least 2 is undecidable at one intermediate degree and no fragment is complete, while the whole problem is Σ1-hard. Tabulates every known threshold, with its gap. Written proof, not independently audited. [Package](UndecidabilityThresholdsOfFragmentFamilies/)
<!-- thresholds-fragments-20261207:end -->


<!-- omega-of-rings-20261207:start -->
### SolvabilityProbabilitiesAreNotRandom
For every c.e. subset of a c.e. prefix-free code of computable measure, the measure is not Martin-Löf random (direct proof from Kučera–Slaman). Hence the probability Ω_R that a random polynomial system is solvable over a computable ring R is left-c.e., wtt-equivalent to H10(R), and never random, for every such encoding: no ring has a Chaitin-type halting probability, and randomness enters Diophantine problems only through answers along families. Information tiers: decidable (log n), array-computable c.e. (log n + o(log n)), m-complete Σ₁ (exactly 2 log n; all Σ₁-complete Hilbert's tenth problems collapse here), Π₂/Σ₂-hard (n − O(log n), e.g. finiteness of value sets over Z and over Q assuming Bhargava–Burungale). Written proof, not independently audited. [Package](SolvabilityProbabilitiesAreNotRandom/)
<!-- omega-of-rings-20261207:end -->


<!-- tiers-synthesis-20261207:start -->
### TiersOfUndecidability
Synthesis and index of twelve packages on whether undecidable Diophantine-type problems split into tiers. Most candidate tiers collapse (degrees among Σ₁-complete problems, proof-theoretic profiles, generic-case tiers, hard cores, random solvability probabilities); real partitions survive below and above the halting set, in the source of undecidability (arithmetic versus Galois), in uniformity across bounded fragments, and in information content. Written proofs in the linked packages, not independently audited. [Package](TiersOfUndecidability/)
<!-- tiers-synthesis-20261207:end -->


<!-- encoding-spectra-cylinders-20261207:start -->
### EncodingSpectraOfCylinders
For a problem whose yes-set is a cylinder (Hilbert's tenth problem over any integral domain, solution-counting variants, product-system fragments), the asymptotic behaviours realised over all computable encodings are exactly those of the sets m-reducible to it. Consequences: a c.e. problem is creative iff every c.e. set appears exactly off a fixed density-zero set under some encoding; every undecidable cylinder, of any degree, has both a generically computable encoding and one with generic bound 0, so generic-case tiers of H10 are m-degree invariants. Written proof, not independently audited. [Package](EncodingSpectraOfCylinders/)
<!-- encoding-spectra-cylinders-20261207:end -->


<!-- fine-grained-undecidability-part1-20261207:start -->
### FineGrainedUndecidabilityICollapseTheorem
Part I of a two-part synthesis on ranking undecidable Diophantine-type problems. One Collapse Theorem shows that degree, encoding-dependent generic and coarse behaviour, hard cores, randomness of solvability probabilities, information content, instance profiles and provable-completeness tiers all fail to stratify creative problems, with an exact accounting of which input each collapse needs (computable isomorphism of cylinders for three, mere c.e.-ness for two, effective inseparability plus a stated provability hypothesis for instance profiles, definitional dependence for the proof-theoretic tier). It lists what survives each collapse and corrects five overstatements found by cross-checking the underlying packages. Written proof, not independently audited. [Package](FineGrainedUndecidabilityICollapseTheorem/)
<!-- fine-grained-undecidability-part1-20261207:end -->


<!-- solution-count-levels-20261207:start -->
### SolutionCountLevelsUnderSingleFoldRepresentations
Exact arithmetical and Ershov levels of every solution-count problem {P : #P in M} (M computable): m-c.e.-complete when M changes finitely often and agrees at infinity, otherwise Sigma_2- or Pi_2-complete. Unconditional over polynomial rings D[T] (via Miller–Shlapentokh), and over N / Z conditional on the single-fold theorem (claimed in a 2026 preprint). Also: total height bounds for finitely-solvable equations are high over 0', "P is finite-fold" is Pi_3-complete, and "P is single-fold" is Pi_1-complete. Written proof, not independently audited. [Package](SolutionCountLevelsUnderSingleFoldRepresentations/)
<!-- solution-count-levels-20261207:end -->


<!-- fine-grained-undecidability-part2-20261207:start -->
### FineGrainedUndecidabilityIIGenuinePartitions
Part II of a two-part synthesis on ranking undecidable Diophantine-type problems: the partitions that survive the Collapse Theorem of Part I. It organises them along five axes (the arithmetical ladder up to Σ₄ and Σ¹₁, degrees below the halting set over computable fields, the source of undecidability measured by Diophantine interpretability, uniform versus fixed-shape undecidability, and threshold laws), with a dependency graph, a 22-row problem × invariant table, positioning against the surveys, and a ranked list of open problems. Two small cells are proved here (Σ₁-hardness and Π₂ bounds for infinitude over function fields; non-uniformity of H10 over algebraic extensions of finite fields). Written proof, not independently audited. [Package](FineGrainedUndecidabilityIIGenuinePartitions/)
<!-- fine-grained-undecidability-part2-20261207:end -->


<!-- product-band-20261207:start -->
### ProductSystemsFixedShapeBand
Product systems with n products at shape k = s − r are generically decidable for k ≥ 2n + 1 (integral Hasse principle via a fibration with affine-linear fibres, a codimension-two degeneracy locus and Ekedahl's sieve) and for k = n + 1 (an explicit Runge argument). This shrinks the open middle band from n < k < 3n to n + 2 ≤ k ≤ 2n, which is the log Calabi–Yau / log-general-type range of the completed variety. Written proof, not independently audited. [Package](ProductSystemsFixedShapeBand/)
<!-- product-band-20261207:end -->


<!-- inf-points-rings-20261207:start -->
### InfinitelyManyPointsAcrossRings
The level of "P = 0 has infinitely many solutions in R" ring by ring. Over computable large perfect fields it collapses to Sigma_1, via an existential smooth-curve criterion, and is Sigma_1-complete whenever H10 is (PAC and pseudo-finite examples). It is Pi_2-complete unconditionally over every polynomial ring D[T] in characteristic 0 (via Miller–Shlapentokh), and over Z under finite-fold. For O_K, Q (assuming Bhargava–Burungale) and F_q[t] it is reduced to the existence of a finite-fold Diophantine model of N. Written proof, not independently audited. [Package](InfinitelyManyPointsAcrossRings/)
<!-- inf-points-rings-20261207:end -->


<!-- galois-fragments-20261207:start -->
### BoundedGaloisDataGovernFixedShapeHilbertTenth
Over PAC fields of characteristic 0, the fragment of Hilbert's tenth problem with v unknowns and degree d is governed by the image of the absolute Galois group in Galois groups of permutation degree at most T(v, d). Non-uniform undecidability holds exactly when each bounded root datum is decidable but not uniformly. Every uniformly c.e. ascending sequence of degrees is realised by the fragments of a computable PAC field, including intermediate fragments under a 1-complete whole problem. Fragments are templates over every ring. Written proof, not independently audited. [Package](BoundedGaloisDataGovernFixedShapeHilbertTenth/)
<!-- galois-fragments-20261207:end -->


<!-- analytic-completeness-two-variables-20261207:start -->
### AnalyticCompletenessOfDiophantineProblemsInTwoVariables
Hilbert's tenth problem over entire functions on C² with the constants z₁, z₂, e^{2πiz₁}, e^{2πiz₂} is Σ¹₁-complete, and so is its analogue over entire functions on C_p² with z₁, z₂ and s(z_j) = ∏(1 − pⁿz_j). These problems are therefore not arithmetical. Modulo a function vanishing on a sequence of lines, the ring becomes a product of one-variable rings, and the crossing lines couple consecutive factors. In the plain language the same holds over C² if exponentials are Diophantine in one variable. Without coupling between points one only gets Π⁰₂. Written proof, not independently audited. [Package](AnalyticCompletenessOfDiophantineProblemsInTwoVariables/)
<!-- analytic-completeness-two-variables-20261207:end -->


<!-- fd-linked-20261207:start -->
### FragmentDichotomyFailsForLinkedModels
A computable polynomial ring K[T] over an infinite multiquadratic field has a 1-complete Hilbert's tenth problem and a linked Diophantine model of Z (Denef), yet its fragment of one unknown and degree 2 has intermediate Turing degree. So "decidable or 1-complete" fails for rings with a linked model of Z, and the surviving form concerns finitely generated rings. Also: templates realise every c.e. degree, closure properties cannot force the dichotomy, and two-unknown H10(Z) is decidable under effective Mordell. Written proof, not independently audited. [Package](FragmentDichotomyFailsForLinkedModels/)
<!-- fd-linked-20261207:end -->


<!-- section-principle-scope-20261207:start -->
### SemialgebraicSectionPrincipleScopeAndSmoothFailure
The semialgebraic section principle, which would make Hilbert's tenth problem over C^k function rings Σ₁, is false for C^∞: y² = x g² with y(1) = 1 has a smooth solution on [−1,1] and no Nash solution. It holds for families with finite fibres (every continuous section is then semialgebraic) and for semialgebraically locally trivial families. The open part is confined to the degeneration strata. The package also gives an upper-bound criterion and a placement table of function rings between Σ₁ and Σ¹₁. Written proof, not independently audited. [Package](SemialgebraicSectionPrincipleScopeAndSmoothFailure/)
<!-- section-principle-scope-20261207:end -->


<!-- weihrauchh10-20261207:start -->
### WeihrauchDegreesOfDiophantineDecisionAndSearch
Weihrauch classification of Diophantine decision and search. Over Z the list version of decision is LPO and its parallelisation lim, while one discrete system is strictly weaker; over entire functions on C^2 with one entire parameter, decision is chi_{Pi^1_1} and search is choice on Baire space, and the two are incomparable. Systems with exactly the halting set as solvable instances can have no hyperarithmetical search, and the witness subring of an omega-model is positive-existentially closed iff the model contains paths of computable ill-founded trees. Internally audited, not human-reviewed. [Package](WeihrauchDegreesOfDiophantineDecisionAndSearch/)
<!-- weihrauchh10-20261207:end -->


<!-- h10entire2-20261207:start -->
### HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete
Solvability of polynomial systems over the entire functions on C^2 with the constants z_j and exp(2 pi i z_j) is Sigma^1_1-complete, and likewise over p-adic entire functions on C_p^2 with z_j and s(z_j). Modulo exp(2 pi i z_2)-1 the ring is a product of one-variable rings, positive-existential formulas pass to the product line by line, and transverse lines code a path through a tree. Standalone paper with full proofs, conditional statements for the plain languages, and a Pi^0_2-complete uncoupled class. Internally audited, not human-reviewed. [Package](HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete/)
<!-- h10entire2-20261207:end -->


<!-- paper-a-20261207:start -->
### HilbertTenthIndexSetsAndDegreeSpectra
Hilbert's tenth problem over computable fields takes exactly the c.e. Turing degrees, and its 1-degrees are exactly those of positive Boolean closures of c.e. sets, realised by pseudo-finite algebraic extensions of F_p and by algebraic PAC fields of characteristic 0. Over the uniform family of computable fields, "H10 decidable" and "H10 1-complete" are Sigma3-complete and "H10 Turing complete" is Sigma4-complete. Includes a computable pseudo-finite field whose H10 is computably isomorphic to H10(Z) but which interprets no Z. Internally audited, not human-reviewed. [Package](HilbertTenthIndexSetsAndDegreeSpectra/)
<!-- paper-a-20261207:end -->


<!-- paper-c-20261207:start -->
### UniformVersusFixedShapeHilbertTenth
Over PAC fields each fixed-shape fragment of H10 is sandwiched between bounded root sets and governed by bounded Galois quotients; a computable PAC field has 1-complete H10 while every fragment is decidable. A linked model of Z forces a Sigma1-hard fragment but not conversely, and K_Y[T] refutes the decidable-or-complete dichotomy for rings with a linked model of Z. Includes a realisation theorem for bounded root data. Internally audited, not human-reviewed. [Package](UniformVersusFixedShapeHilbertTenth/)
<!-- paper-c-20261207:end -->


<!-- fragseq-20261207:start -->
### FragmentDegreeSequencesOfComputablePACFields
Exact characterisation of the sequences of Turing degrees that fixed-shape fragments of H10 run through along a computable chain in computable fields: the ascending sequences with uniformly c.e. representatives, with the whole problem any c.e. degree above their join. Strictly ascending chains occur with the whole problem 1-complete or low; jumps can be placed at prescribed primes; explicit non-realisable sequences. Internally audited, not human-reviewed. [Package](FragmentDegreeSequencesOfComputablePACFields/)
<!-- fragseq-20261207:end -->


<!-- condred-20261207:start -->
### ConditionalReductionsInDiophantineUndecidability

Every conditional result of a group of packages on Diophantine undecidability, stated as an explicit implication and proved in full. Covered: finite-fold and single-fold representations (Inf Pi2-complete, exact-count classification, and the gap between single-fold over N and over Z), finite-fold models of N in rings and their absence from large fields with existential theory below 0', consequences of Z being Diophantine in Q (including the refutation of Mazur's real-topology conjecture for smooth quasi-projective varieties), and plane-curve infinitude under finite Sha. Internally audited, not human-reviewed. [Package](ConditionalReductionsInDiophantineUndecidability/)
<!-- condred-20261207:end -->


<!-- qfrontier-20261207:start -->
### RationalNumbersWithoutDiophantineIntegers

What survives over Q without assuming Z is Diophantine in Q. Unconditional results: generic decidability of H10(Q) at shapes n+1 > (d-1)2^d (Birch), co-H10(Z)-hardness of inclusion of Diophantine subsets via Koenigsmann against zero-set inclusion equivalent to co-H10(Q), Sigma1 infinitude on plane curves, and undecidability for Z[1/S] with S finite. Also the precise extent to which the Bhargava-Burungale theorem refutes Mazur's conjecture (all varieties, smooth quasi-projective, semialgebraic; not smooth projective), with a full invariant table. Internally audited, not human-reviewed. [Package](RationalNumbersWithoutDiophantineIntegers/)
<!-- qfrontier-20261207:end -->


<!-- unconditional-curve-sections-20261207:start -->
### UnconditionalPolynomialSectionsOfCurveFamilies
The decidability of Hilbert's tenth problem over C[z] and over entire functions in generic fibre dimension at most 1 was conditional only on effective Mordell over complex function fields, which is a theorem with explicit constants (Esnault–Viehweg 1990). A comparison lemma turns that height bound into degree bounds for polynomial coordinates, so both decidability results become unconditional; isotrivial families need no number-field arithmetic. Written proof, not independently audited. [Package](UnconditionalPolynomialSectionsOfCurveFamilies/)
<!-- unconditional-curve-sections-20261207:end -->


<!-- kronecker-20261207:start -->
### KroneckerCoupledLinesOverEntireFunctions
Tilting the second exponential to e^{2 pi i(z_2 - omega z_1)} does not change the complexity: the slope omega is positive-existentially definable, so Hilbert's tenth problem over entire functions of two variables in this language is Sigma^1_1-hard for every complex omega and Sigma^1_1-complete for computable omega, with no dependence on Diophantine properties of omega. Also: Sigma^1_1-hardness for any two independent rationally normalised linear forms, Sigma_1-hardness with one exponential (Sigma^1_1 under a one-variable hypothesis), and the exact scale obstruction for unnormalised forms. Written proof, not independently audited. [Package](KroneckerCoupledLinesOverEntireFunctions/)
<!-- kronecker-20261207:end -->


<!-- surface-fibres-20261207:start -->
### SurfaceFibresOverPolynomialRings
Map of Hilbert's tenth problem over C[z] in generic fibre dimension 2. Components finite over products of hyperbolic curves and split tori have polynomial points of computably bounded degree, so they are decidable in every fibre dimension; full decidability in dimension 2 would settle integer solvability of two-variable equations (open); under an explicit effective function-field Vojta hypothesis all log-general-type components are decidable; and rank-one Pell tori with constant parameters embed Skolem-type zero problems. Written proof, not independently audited. [Package](SurfaceFibresOverPolynomialRings/)
<!-- surface-fibres-20261207:end -->


<!-- witt-vectors-20261207:start -->
### DiophantineProblemsOverWittVectors
Hilbert's tenth problem over the big Witt vectors W(Z) is exactly H10(Z) in the ring language, but becomes Sigma^1_1-complete once Verschiebung V_2 (or F_2 and V_2) is added; the same holds for p-typical Witt vectors over Z with F and V, every prime p. Dwork's congruences make the scaled differences of ghost coordinates free integers and Frobenius shifts them, reproducing the coupled-lines mechanism. Over Z_p coefficients the problem drops to Pi^0_1 by compactness. Written proof, not independently audited. [Package](DiophantineProblemsOverWittVectors/)
<!-- witt-vectors-20261207:end -->


<!-- weyl-integers-20261207:start -->
### IntegersInTheWeylSkewField
In the Weyl skew field D₁(C) = C(x)(∂) the integers are positive-existentially definable from the single named element x (equivalently ∂, or x∂): they are the eigenvalues of x d/dx on the definable subfield C(x). Hence Hilbert's tenth problem over D₁ has a negative answer and its existential theory is Σ₁-complete, the one-derivation complex case left open in Eggink's work on K(∂). The same holds for K(∂) whenever the only powers of x in K are integral, e.g. meromorphic or formal Laurent coefficients. Written proof, not independently audited. [Package](IntegersInTheWeylSkewField/)
<!-- weyl-integers-20261207:end -->


<!-- sprayfibred-20261207:start -->
### EntireSolutionsInSprayFibredFamilies
Hilbert's tenth problem over entire functions of one variable: for polynomial systems whose solution families carry fibre-dominating holomorphic sprays away from finitely many points (affine-space, torus, homogeneous, flexible and twisted Danielewski fibres, possibly non-isotrivial), an entire solution exists iff local holomorphic germs exist at the finitely many bad points (local-global principle via Forstnerič's Oka principle for ramified maps), and this is decidable by a multiplicity-one test on a resolution. Example u²v³ = z: continuous solution, no entire one. Any undecidability proof must use infinitely many non-spray-fibred components; the "Oka or hyperbolic" split fails in fibre dimension ≥ 2 and the leftover regimes are described. Written proof, not independently audited. [Package](EntireSolutionsInSprayFibredFamilies/)
<!-- sprayfibred-20261207:end -->


<!-- coupled-product-20261207:start -->
### CoupledProductPrincipleForAnalyticCompleteness
An abstract theorem behind the known Sigma^1_1-complete Diophantine problems: a Diophantine coding of integer sequences with a Diophantine shift gives Sigma^1_1-hardness, with instances over entire functions on C^2 and C_p^2, Kronecker tilts, Z^N with shift and Witt vectors. The matching cap: products of compact or saturated factors with decidable existential theory, coupled by a shift, stay in Pi^0_1 (C^N, Z_p^N), and finite factors are decidable. Ordinal ranks of unsolvable instances are not bounded by the shape of the system: one fixed-shape family is cofinal for every Pi^1_1-norm. Written proof, not independently audited. [Package](CoupledProductPrincipleForAnalyticCompleteness/)
<!-- coupled-product-20261207:end -->


<!-- operator-ladder-20261207:start -->
### OperatorLadderOverEntireFunctions
Hilbert's tenth problem over entire functions of one variable is open; this package sorts single additions to the language. The derivative, dilation f(az) by an algebraic non-root of unity, composition with z^d, or a named sin(πz) or 1/Γ each make it undecidable through one lemma (a Diophantine family of monomials gives N), while point evaluations, a constant predicate or rotation by a root of unity change nothing; the shift f(z+1) and named e^z stay open. Written proof, not independently audited. [Package](OperatorLadderOverEntireFunctions/)
<!-- operator-ladder-20261207:end -->


<!-- wirtinger-20261207:start -->
### WirtingerDerivativesOverSmoothFunctionRings
Hilbert's tenth problem with the constant z is decidable over smooth and over real-analytic complex functions on the plane; adding the holomorphic derivative ∂/∂z makes both undecidable, since z∂f = nf has a nonzero smooth solution only for n ∈ N (Taylor series plus a Laurent estimate). The antiholomorphic derivative alone instead defines the ring of entire functions, so its status sits above the open entire-function problem; one natural route to undecidability there is shown to fail. Written proof, not independently audited. [Package](WirtingerDerivativesOverSmoothFunctionRings/)
<!-- wirtinger-20261207:end -->


<!-- valueseq-20261207:start -->
### ValueSequencesOfEntireSolutions
Can one-variable entire solutions of polynomial systems couple neighbouring sites, as the lines of the two-variable exponential construction do? In spray-fibred (Oka) components values at any discrete set of sites are independent (free interpolation); Pell spins at the zeros of an unknown discriminant are free; in fibre dimension at most one, pattern sets on Z are finite unions of eventually-constant products plus a countable set, so the golden-mean shift is not representable while the full shift is. The obstruction extends to flexible-over-rigid families in any dimension and breaks exactly on non-Oka, non-hyperbolic fibres such as log Calabi-Yau surfaces. Written proof, not independently audited. [Package](ValueSequencesOfEntireSolutions/)
<!-- valueseq-20261207:end -->


<!-- depth-rbiso-20261207:start -->
### ResourceBoundedIsomorphismOfDiophantineProblems
Natural encodings of Hilbert's tenth problem (fixed-shape equations with binary coefficients, systems over Z, rings of integers, polynomial rings, product fragments) are complete for the c.e. sets under projections and hence first-order (Dlogtime-uniform AC0) isomorphic to the halting set. The collapse stops not at a resource bound but at the length convention: no length-determined bijection, however powerful, identifies a projection-complete set with its one-bit padding. Fixed-shape equations with unary coefficients are computably but not polynomial-time isomorphic to the halting set. Written proof, not independently audited. [Package](ResourceBoundedIsomorphismOfDiophantineProblems/)
<!-- depth-rbiso-20261207:end -->


<!-- top-ladder-20261207:start -->
### WitnessEffectivityLadderForAnalyticHilbertTenth
For entire functions on C^2 with z_j and e^{2 pi i z_j}, restricting the witnesses of a fixed family of polynomial systems to a Turing ideal makes solvability equivalent to "a computable tree has a path in the ideal". The same family is Sigma^0_3-complete for computable witnesses, Sigma^0_{n+3}-complete for witnesses computable from 0^(n), Sigma^0_1(0^(omega))-complete for arithmetical ones, Pi^1_1-complete for hyperarithmetical ones and Sigma^1_1-complete in general. Written proof, not independently audited. [Package](WitnessEffectivityLadderForAnalyticHilbertTenth/)
<!-- top-ladder-20261207:end -->


<!-- exact-rank-20261207:start -->
### ProductSystemsExactRankReduction
Linear systems over Z with two product constraints are decidable, now using only the decidability of one quadratic equation: a shift-and-bound lemma shows that any system whose products are individually affine in the unknowns drops one product. Three-product systems are decided except for one residual class (pairs of quadrics with a coupled free direction), and at fixed shape every generic three-product system is decidable, closing the band k in {5, 6}; in general the band reduces to the previous level. Written proof, not independently audited. [Package](ProductSystemsExactRankReduction/)
<!-- exact-rank-20261207:end -->


<!-- top-growth-20261207:start -->
### GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo
Over entire functions on C^2 with z_j and e^{2 pi i z_j}, H10 is Sigma^1_1-complete without growth restriction; any computable union of growth classes (exponential type, finite order, order below rho) is sigma-compact by Montel, which puts H10 in Sigma^0_2, and with these constants it is Sigma^0_2-complete via counter-machine runs with linearly growing data. The level does not depend on the order. Written proof, not independently audited. [Package](GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo/)
<!-- top-growth-20261207:end -->


<!-- count99-20261207:start -->
### UniversalProductCountReconciled
The two product-count thresholds in circulation (107 and 99) are the same count before and after three proved sign savings, not rival counts. Sun's universal quadratic system is re-counted at 50 products line by line, the sign chase and savings are re-checked, and the result is: linear systems over Z with n product constraints are undecidable for n at least 99, conditional on Sun's preprint, while two products are decidable, so the threshold lies in [3, 99]. Written proof, not independently audited. [Package](UniversalProductCountReconciled/)
<!-- count99-20261207:end -->


<!-- depth-omega-20261207:start -->
### SolvabilityProbabilitiesAndStrongReducibilities
Settles whether the solvability probability of a c.e. problem under a computable-measure prefix code is wtt-reducible to the problem. For every wtt-complete problem (all Sigma_1-complete Diophantine problems) the two are wtt-equivalent. A finite-injury construction inside a complete code gives a c.e. set X whose probability is not wtt-reducible to X and to which X is not tt-reducible; tt-reducibility of H10 to its own probability stays open. Written proof, not independently audited. [Package](SolvabilityProbabilitiesAndStrongReducibilities/)
<!-- depth-omega-20261207:end -->


<!-- top-ceiling-20261207:start -->
### CeilingTheoremsForHilbertTenthProblems
A positivity ceiling: Sigma^1_n-presented rings have Sigma^1_n H10, Sigma^1_2 presentations give absolute H10, sigma-compact ones Sigma^0_2 and compact ones Pi^0_1. Beyond real presentations the ceiling fails: the parameter-free Sierpinski ring F_2^{R^2}/(V+H) satisfies 1=0 iff CH, and ultrapowers of Z with one named element have H10 equal to the trace of the ultrafilter on c.e. sets, with continuum many values. H10 sets are closed under conjunction (domains also disjunction), so d.c.e.-complete and co-d.c.e.-complete degrees are not realized. Written proof, not independently audited. [Package](CeilingTheoremsForHilbertTenthProblems/)
<!-- top-ceiling-20261207:end -->


<!-- top-zeroset-20261207:start -->
### ZeroSetCriterionForAnalyticCompleteness
H10 over entire functions on C^2 with z_1, z_2, s(z_1), s(z_2) is Sigma^1_1-complete whenever s is computable with infinitely many simple zeros D and the integers are Diophantine over (C; D); no shift on D is needed because the solution chooses the successor line. Examples: sin(pi z), 1/Gamma, z prod(1 - z/n^k), the Weierstrass sigma function of Z[i], and e^z - 1 with the constant pi. A single exponential, e^z without pi, and disc-type domains stay open. Written proof, not independently audited. [Package](ZeroSetCriterionForAnalyticCompleteness/)
<!-- top-zeroset-20261207:end -->


<!-- depth-rfn-20261207:start -->
### ReflectionCostOfProvabilityReductions
Reducing Hilbert's tenth problem to "T proves this equation solvable" inside a theory S costs exactly uniform Sigma_1-reflection for T, for every faithful reduction (one where S knows T sees the forward implication instance by instance); the exact obstruction for unfaithful reductions is isolated and the general case left open. Also: base theories of the main reductions (encoding layer in IDelta_0, MRDP step in EA) and consistency ranks of refutable instances with height the Pi_1-ordinal of T under an explicit conservation hypothesis. Written proof, not independently audited. [Package](ReflectionCostOfProvabilityReductions/)
<!-- depth-rfn-20261207:end -->


<!-- generic-std-20261207:start -->
### GenericDecidabilityOfStandardEncodings
Generic-case Hilbert tenth problem over Z for the standard height-box encoding at fixed number of unknowns n and degree d. The density of everywhere locally solvable equations is zero exactly for one unknown and for quadratics in two unknowns (where 100% are locally obstructed) and positive otherwise; for n > (d-1)2^d, van Ittersum's quantitative Birch theorem makes the problem generically decidable unconditionally by an explicit search bound; two unknowns with degree at least 4 and the middle range stay open. Written proof, not independently audited. [Package](GenericDecidabilityOfStandardEncodings/)
<!-- generic-std-20261207:end -->


<!-- depth-wrm-20261207:start -->
### WeihrauchAndReverseMathematicsOfDiophantineProblems
Deciding one Diophantine system is a discrete Weihrauch degree, exactly one-query truth-table reducibility, so all Sigma_1-complete problems sit at chi_K, strictly below LPO and C_N and incomparable with C_2; real coefficients reach LPO (one integer unknown) and LPO' (one rational unknown or four integer unknowns), which bounds every shape. Over the two-variable entire ring the solution-existence principle is Sigma11-AC0, decision is Pi11-CA0 and separation is ATR0 over ACA0 (given the reduction in ACA0, argued); Myhill's isomorphism theorem is provable in RCA0. Written proof, not independently audited. [Package](WeihrauchAndReverseMathematicsOfDiophantineProblems/)
<!-- depth-wrm-20261207:end -->


<!-- inf-two-20261207:start -->
### InfinitelyManySolutionsAndTwoUnknowns
"Infinitely many integer solutions" is equivalent over N and over Z, so finite-fold representations over N alone would make it Pi_2-complete over Z; for exponential Diophantine equations this holds unconditionally. A subset of Z defined with one auxiliary unknown is finite plus residue classes plus a sparse set, so N is not Diophantine over Z with one auxiliary unknown, and the obvious single-fold routes are blocked by symmetry. Two-unknown equations: decidable for degree at most 3 and on the classical effective classes, and in general under effective Siegel (hence under explicit abc). Written proof, not independently audited. [Package](InfinitelyManySolutionsAndTwoUnknowns/)
<!-- inf-two-20261207:end -->


<!-- breadth-pairs-20261207:start -->
### RootAndHilbertTenthDegreePairsOfFields
For algebraic fields H10 is c.e. in and above the root set, and every such pair of degrees occurs: in particular every c.e. degree is the H10-degree of a computable algebraic PRC field with decidable root set, and the halting set gives a computable algebraic field with decidable roots and 1-complete H10 (already in 3 unknowns, degree 2), unconditionally, with the information carried by surviving orderings. The interval law holds exactly for fields finitely generated over their algebraic part and fails already in transcendence degree 1, where every enumeration degree occurs. A field with decidable H10 always has a decidable proper finite extension. Written proof, not independently audited. [Package](RootAndHilbertTenthDegreePairsOfFields/)
<!-- breadth-pairs-20261207:end -->


<!-- breadth-fg-20261207:start -->
### HilbertTenthCompleteForFinitelyGeneratedRings
Assembles from the literature (Koymans–Pagano, Eisenträger, Pheidas and others) and upgrades to 1-completeness: H10 with coefficients is computably isomorphic to H10(Z) for every infinite finitely generated commutative ring, and among finitely generated fields only the number fields remain open. With integer coefficients only, rings with number-field fraction field are still 1-complete (rigid-root lemma), but F_p[t] has decidable H10, so the parameter convention can move a finitely generated ring from decidable to complete. Written proof, not independently audited. [Package](HilbertTenthCompleteForFinitelyGeneratedRings/)
<!-- breadth-fg-20261207:end -->


<!-- breadth-psf-20261207:start -->
### PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic
A computable pseudo-finite field of characteristic 0 with 1-complete H10, supersimple theory and every bounded fragment decidable, built from a recursive pseudo-finite field of Jarden–Shlapentokh with explicit detector polynomials. Every abelian extension of Q^tr(√−1) is ω-free PAC, hence NSOP_1, so the earlier computable PAC fields with 1-complete H10 or a Σ1-complete fragment interpret no Z at all, linked or unlinked. Fields between Q and Q((t)) inherit the projective point problem of Q exactly, and, assuming Bhargava–Burungale, the purely transcendental ones and those built from curves with infinitely many points define Z parameter-free; curves of genus at least 2 stay open. Written proof, not independently audited. [Package](PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic/)
<!-- breadth-psf-20261207:end -->


<!-- expshift-20261207:start -->
### ExponentialAndDoubleShiftRungsOverEntireFunctions
Hilbert's tenth problem over the ring of entire functions becomes undecidable with a named e^z, e^{h(z)} or sin z: divisibility by z - c puts the complex exponential field on the constants, and Laczkovich proved its existential theory undecidable. Two shifts f(z+1), f(z+tau) with tau irrational have only exponentials as common eigenfunctions, which gives the same conclusion and the family (c, e^{cz}). One shift stays open, with the exact obstruction and four sufficient conditions. Written proof, not independently audited. [Package](ExponentialAndDoubleShiftRungsOverEntireFunctions/)
<!-- expshift-20261207:end -->


<!-- towers-20261207:start -->
### LocalGlobalPrincipleAlongFibredTowers
Tower principle for entire solutions. Let X → Y → C be a tower where X → Y is a bundle with connected elliptic fibres off E. Then an entire section of Y lifts to X iff it lifts locally at each of its possibly infinitely many crossings with E. This uses Forstnerič's ramified Oka principle with an infinite bad set, whose hypotheses were checked against the source. Classical multiplicity conditions are removed by root covers that keep the fibre dimension. The naive tower lemma, which allows horizontal ramification, would decide all of H10 over O(C) (Noether normalisation). Written proof, not independently audited. [Package](LocalGlobalPrincipleAlongFibredTowers/)
<!-- towers-20261207:end -->


<!-- commcomp-20261207:start -->
### CommutingCompositionRungOverEntireFunctions
Hilbert's tenth problem over the ring of entire functions becomes undecidable with the composition operator f -> f(z^2 + z), and more generally f -> f(P) for any algebraic P of degree at least 2 with a fixed point of root-of-unity multiplier, and for Chebyshev polynomials. The commuting equation f(P) = P(f) is quantifier-free, its entire solutions are the iterates of P (Baker growth argument, Ritt, Boettcher), and at a parabolic fixed point the iteration count is a Taylor coefficient. General P stays open. Written proof, not independently audited. [Package](CommutingCompositionRungOverEntireFunctions/)
<!-- commcomp-20261207:end -->


<!-- frobenius-witt-20261207:start -->
### FrobeniusAloneOverWittVectors
Hilbert's tenth problem over the Witt vectors W(Z) with Frobenius F_2 alone, with no Verschiebung, is Sigma^1_1-complete, and so is the p-typical case W_{p^inf}(Z) with F, for every prime p. The proof certifies that an unknown multiple tN* of the eigenvector N* is nonzero, uses ratios to pass to rational sequences with the shift, and forces integrality with an Archimedean countdown. It also shows why Frobenius cannot define V(1), and why the method degenerates over Z_p. Written proof, not independently audited. [Package](FrobeniusAloneOverWittVectors/)
<!-- frobenius-witt-20261207:end -->


<!-- breadth-jumps-20261207:start -->
### FragmentJumpPositionsOverPACFields
Over computable PAC fields the Turing degree of the fixed-shape fragment H10_{v,d} can jump at any prescribed degrees, prime or composite, by any uniformly c.e. degrees, and can jump off the one-unknown axis (at two unknowns, degree 2, before any one-unknown jump). Every detection set is an up-set between explicit bounds; the exact family of detection sets is open. Written proof, not independently audited. [Package](FragmentJumpPositionsOverPACFields/)
<!-- breadth-jumps-20261207:end -->


<!-- surfaces-20261207:start -->
### EntireSolutionsInSurfaceFamilies
H10 over O(C) in fibre dimension two. Decidable: arrangement complements (P² minus 4 general lines has κ̄ = 2 and is not M_{0,5}), A¹- and C*-fibred surfaces with classical multiplicities or a hyperbolic Campana base, and P² minus a conic and a line (local germ test). P² minus a smooth cubic is equivalent to representing ∏(z−b)^k by a cubic form. It is decidable conditionally on a family version of Xie's 2026 ellipticity preprint. The residual class is listed exactly; its core is hyperbolic fibres along transcendental base sections. Written proof, not independently audited. [Package](EntireSolutionsInSurfaceFamilies/)
<!-- surfaces-20261207:end -->


<!-- antihol-20261207:start -->
### AntiholomorphicCoordinatesOverSmoothFunctionRings
On smooth or real-analytic functions on the plane with z and d/dzbar, any named w = zbar + h (h entire) with one nondegenerate zero makes the existential theory undecidable: at such a zero the eigenvalues of w d/dzbar are natural numbers (triangular leading term, gauge factor, unique continuation off a discrete zero set). So deciding the structure with d/dzbar alone, which would decide H10 over entire functions, reduces to whether a nondegenerate zero can be forced existentially; that remains open, with a monotonicity obstruction. Written proof, not independently audited. [Package](AntiholomorphicCoordinatesOverSmoothFunctionRings/)
<!-- antihol-20261207:end -->


<!-- shift-levels-20261207:start -->
### ShiftCoupledSequenceRingsExactLevels
Exact complexity of Hilbert's tenth problem for sequence rings A^N with the shift. Over C (and any algebraically closed field) it is decidable, which is known from the effective difference Nullstellensatz of Ovchinnikov–Pogudin–Scanlon. Over Z_p, and over the Witt vectors over Z_p with F and V, it is Pi^0_1-complete, because a Turing tape fits in a p-adic coordinate and Hooper's immortality problem reduces to it. Over R, Q and real algebraic numbers it is Sigma^1_1-complete, by an Archimedean four-squares countdown. Written proof, not independently audited. [Package](ShiftCoupledSequenceRingsExactLevels/)
<!-- shift-levels-20261207:end -->


<!-- rank-one-surfaces-20261207:start -->
### RankOneSurfacesOverPolynomialRings
H10 over C[z] in fibre dimension 2: components T x G_m (one Pell-type integer, one free constant) are decidable, as are all two-dimensional tori of rank at most 1 and all products of two affine curves except products of two rank-one tori (which contain two-variable integer equations). The key input is a Baker-method lemma deciding one-integer exponential-polynomial equations in two bases (Bi-Skolem for rank-2 root groups); T x G_m contains all such instances, and T x G_m^2 (fibre dimension 3) already contains the open order-5 Skolem configuration. Written proof, not independently audited. [Package](RankOneSurfacesOverPolynomialRings/)
<!-- rank-one-surfaces-20261207:end -->


<!-- elliptic-cones-20261207:start -->
### EllipticConesOverPolynomialRings
Over C[z], the weighted cone over an elliptic curve E/C(z) is a fibre-dimension-2 component whose polynomial points carry the whole Mordell-Weil group (rank 68 for Shioda curve), so the principle that each fibre dimension carries one integer holds only for tori and counting integers cannot bound the undecidability threshold. Each point of the line sees only a one-dimensional reduction of the group; reduction-only models are decidable, and the exact missing ingredient for going below 9 is stated. No threshold below 9 is obtained. Written proof, not independently audited. [Package](EllipticConesOverPolynomialRings/)
<!-- elliptic-cones-20261207:end -->


<!-- tmtransform-20261207:start -->
### ThueMorseTransformConjectures
Proofs of six OEIS statements about Thue–Morse transforms: Mathar's A285972 = shifted A285960, Yanev's formula for A286044 via A003160, Kimberling's densities for A003157 and A286045, Arndt's ascent conjecture for A003160, and the unproved formulas A003160(n) = A003159(n+1)-(n+1) and A003157(n) = A036554(n)+n. All six lie in the decidable theory of 2-automatic sequences; the key step writes the {011->0}-transform of Thue–Morse as a 2-block coding of Thue–Morse itself. Written proof, not independently audited; every statement re-checked numerically from the OEIS definitions. [Package](ThueMorseTransformConjectures/)
<!-- tmtransform-20261207:end -->


<!-- oeis-elementary-proofs-20261207:start -->
### OeisConjecturesElementaryProofs
Short proofs of the conjectures in OEIS A394407 (primes and phi/tau) and A394678 ((n!-1) mod n^2; the composite case), and of the "if" half of A397683 (powers of 3 and 7). Extended exhaustive searches found no counterexample to 54 additive conjectures of Z.-W. Sun involving practical numbers and primes (to 2^26), to a three-branch Collatz-type cycle claim (to 3·10^9), or to the uniqueness of 4100 in A372430 (to 2^54). Counterexamples verified by exact computation; not independently audited. [Package](OeisConjecturesElementaryProofs/)
<!-- oeis-elementary-proofs-20261207:end -->


<!-- fib0010-20261207:start -->
### FibonacciWord0010Transform
Proof of two OEIS conjectures of C. Kimberling on the {0010->2}-transform of the Fibonacci word (A285677): its 1s sit exactly at the Beatty positions floor(n(7-sqrt 5)/2) (A182761), and consecutive 0s (A285678) are 2, 3, 4 or 5 apart (only 2, 3, 5 occur). The overlapping word 0010 falls outside the Allouche–Dekking theorems; the proof factors the Fibonacci word through the conjugate morphism 0 -> 10, 1 -> 0 so that the replacement acts blockwise. Written proof, not independently audited; re-checked numerically with integer-exact floors. [Package](FibonacciWord0010Transform/)
<!-- fib0010-20261207:end -->


<!-- twounk-20261207:start -->
### TwoUnknownEquationsAndMordellWeilRanks
Equations in two unknowns against the announced effective Mordell and Siegel statements (Alpöge and coauthor, Dec 2026, released without proof). Unconditionally, deciding two-unknown equations over a number field K computes Mordell–Weil ranks over K; conditionally on the announced effective Mordell, the converse holds, so two-unknown H10 over K is decidable exactly when ranks over K are computable. Conditionally on the announced effective Siegel, two-unknown H10 over every ring of S-integers, Z and N is decidable, giving 3 ≤ ν(Z) ≤ 11. Written proof, not independently audited. [Package](TwoUnknownEquationsAndMordellWeilRanks/)
<!-- twounk-20261207:end -->


<!-- golden-20261207:start -->
### GoldenRatioOEISStatements
Proofs of four golden-ratio OEIS statements still marked conjectural. Cloitre's characterization of the odd-indexed Fibonacci numbers as the solutions x > 1 of x^2 = ceiling(x*phi*floor(x/phi)) (A001519) is proved via the norm equation y^2 - xy - x^2 = -1. Navarrete's formula: the partial sums of the Wythoff swap permutation equal (n+1)*G(n) (A005206/A293688). Also proved: Ianakiev's records remark (A019446) and Sloane's RUNS remark (A060144). Written proof, not independently audited; re-checked with integer-exact arithmetic. [Package](GoldenRatioOEISStatements/)
<!-- golden-20261207:end -->


<!-- pellfam-20261207:start -->
### PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections
Masser and Zannier proved that Pell's equation A² − D(c)B² = 1 in C[x] is solvable for only finitely many parameters c in their case (a), but left the effective computation of that finite set open. Conditional on the announced effective Zilber–Pink count for mixed Shimura varieties and the announced uniform torsion bound (Alpöge and coauthor, Dec 2026, statements without proof), the set is computable. The route is: count bound, then Galois-orbit degree bound, then torsion-order bound, then elimination. This gives a decidable class of generic-fibre-dimension-2 systems over C[z], and the polynomial-link two-Pell-torus stratum becomes decidable under the announced effective Mordell statement. Written proof, not independently audited. [Package](PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections/)
<!-- pellfam-20261207:end -->


<!-- offspecial-20261207:start -->
### PointsOffSpecialSubvarietiesDecidable
Reads the announced effective Bombieri–Lang and Lang–Vojta height statements (Alpöge and coauthor, Dec 2026, released without proof) as decision procedures. Conditionally on them, rational points on varieties all of whose subvarieties of dimension ≥ 2 are of general type are decidable modulo Mordell–Weil ranks, and integral points on affine varieties all of whose subvarieties of dimension ≥ 2 are of log general type are decidable outright; undecidable Diophantine families must carry log-special subvarieties of dimension ≥ 2 in infinitely many fibres. Written proof, not independently audited. [Package](PointsOffSpecialSubvarietiesDecidable/)
<!-- offspecial-20261207:end -->


<!-- blin3ah-20261207:start -->
### BilinearThreeLeftUnknownsUnderAnnouncedHeights
Collides the announced effective Mordell and Lang–Vojta statements (Alpöge and coauthor, Dec 2026, released without proof) with the BLIN_3 and H_3 frontiers over Z. Conditionally, the curve oracle of BLIN_3 reduces to computing Mordell–Weil ranks (closing the earlier residual case and replacing Stoll's Main Conjecture in genus one), and the log-general-type surface strata reduce to curves, so BLIN_3 ≤_T LOGRAT on κ̄ ≤ 1 surfaces plus ranks. H_3 is untouched: every residual stratum is log-special, and the thresholds 3 ≤ m* ≤ 99, 107, 214 are consistent with every announced statement. Written proof, not independently audited. [Package](BilinearThreeLeftUnknownsUnderAnnouncedHeights/)
<!-- blin3ah-20261207:end -->


<!-- unifff-20261207:start -->
### UniformityStatementsFunctionFieldsAndInfiniteExtensions
Conditional on the announced uniform Mordell count (Alpöge and coauthor, Dec 2026, statement without proof), a specialisation argument shows that every genus g ≥ 2 curve over K(z_1, …, z_r) has at most G(g + [K:Q]) rational points, independently of the Mordell–Weil rank. The announced torsion bound acts on K·Q^CM, and Q^CM = Q^tr(i). By Fried–Haran–Völklein these fields already have decidable theories, so the bound gives nothing for H10 over Q^ab or Q(E_tors); the exact missing ingredient is named. Consistency checks of the torsion and Serre-uniformity statements against Ribet, Zhang, Ruppert, Mazur and isogeny counting found no tension. Written proof, not independently audited. [Package](UniformityStatementsFunctionFieldsAndInfiniteExtensions/)
<!-- unifff-20261207:end -->


<!-- damascus-20261207:start -->
### DamascusInequalityBoundedness
Answers an open question of Sujsuntinukul and Chesneau (arXiv:2601.00916) on the generalized Damascus inequality: whether the set of points with product 1 where the sum of (x_j^n - 1)/(x_j^{n+1} + 1) is positive is bounded. It is unbounded iff (m-2)c_n >= 1, where c_n = n/((n+1)xi_n) and xi_n^{n+1} = (n+1)xi_n + n. Hence it is bounded exactly for m = 3, for m = 4 with n <= 4, and for m = 5, 6 with n = 1, and unbounded otherwise; the authors expected unbounded in general. Written proof, not independently audited; table recomputed exactly. [Package](DamascusInequalityBoundedness/)
<!-- damascus-20261207:end -->


<!-- c-succcop-20261207:start -->
### SuccessorCoprimalityAndSquaresUnderAnnouncedBounds
What the announced abc and Bombieri–Lang statements (Alpöge and coauthor, Dec 2026, released without proofs) change for two weak arithmetic structures. Th(N, S, ⊥) already has the degree of true arithmetic unconditionally (Woods, Richard), so nothing moves there; conditionally on the announced explicit abc over Q, the Erdős–Woods conjecture holds with an explicit window and three-term exceptions are confined below 2^(2^(2^102+1)), which with Woods' theorem makes +, × definable from successor and coprimality. Conditionally on the announced weak Bombieri–Lang, Büchi's problem holds over Q (Vojta), so the positive existential theory of addition with a squares predicate is Σ₁-complete over Z and over Q (the latter assuming Bhargava–Burungale). Written proof, not independently audited. [Package](SuccessorCoprimalityAndSquaresUnderAnnouncedBounds/)
<!-- c-succcop-20261207:end -->


<!-- skolempos-20261207:start -->
### AnnouncedSkolemAndPositivityStatementsConsistency

Reads the announced Lean statements on the Skolem problem and positivity of linear recurrences exactly and checks them against known results. Every explicit bound is equivalent to plain decidability; the announced "tame" non-simple classes reduce to stable, oscillating or simple-dominant ones plus an elementary residue, and the cut |B| < 7A is the least integer above 2pi, with the known order-6 hard instances strictly inside the excluded region. The deep clauses follow from the announced effective subspace statement. Written proof, not independently audited. [Package](AnnouncedSkolemAndPositivityStatementsConsistency/)
<!-- skolempos-20261207:end -->


<!-- carries-20261207:start -->
### CarriesAndGoldenRatioOEISConjectures
Proofs of three OEIS statements. Detlefs's characterization of A048715 (1-bits at least 3 apart) by (x AND 5x) = x and (x OR 3x) = 3x is proved by a carry argument at the lowest close pair of 1-bits. Cloitre's "(k AND 4k) = 0 iff C(5k,k) is odd" (A048716) follows from Kummer's theorem. Cloitre's equation floor(x*phi*floor(x/phi)) = floor(x/phi*floor(x*phi)) is shown to have exactly the terms of A001519 as positive solutions, by reduction to x*phi*{x*phi} <= 1. Written proof, not independently audited; re-checked in exact integer arithmetic. [Package](CarriesAndGoldenRatioOEISConjectures/)
<!-- carries-20261207:end -->


<!-- ppellerh-20261207:start -->
### ProductPellArtinHypothesisUnderAnnouncedERH

The decision procedure for the product x Pell stratum pq = ar + bt, r^2 - dt^2 = 1 with congruences was sufficient on non-Lucas branches only under an Artin-type hypothesis. That hypothesis is shown to be a Chebotarev condition in explicit Kummer fields and to follow, with positive density, from the announced Riemann hypothesis for all Dedekind zeta functions (Hooley-Lenstra-Moree-Stevenhagen argument), so those branches are decidable conditional on the announcement. Written proof, not independently audited. [Package](ProductPellArtinHypothesisUnderAnnouncedERH/)
<!-- ppellerh-20261207:end -->


<!-- c-quadh10-20261207:start -->
### HilbertTenthQuadraticFieldsUnderAnnouncedAbc
The announced explicit abc inequality over number fields (Alpöge and coauthor, Dec 2026, released without proof) is, field by field, exactly the abc input of Pasten–Vidaux. Conditionally on it and assuming Bhargava–Burungale, Z is Diophantine in every quadratic field (H10 1-complete there), in every number field with a rank-stable positive-rank elliptic curve over Q (infinitely many cyclic fields of degree ℓ^n by Mazur–Rubin), and H10 is Σ₁-complete for finitely generated fields whose variety has a smooth point over a real quadratic field. Degree ≥ 3 without such curves and Q^ab stay open, with the obstruction stated. Written proof, not independently audited. [Package](HilbertTenthQuadraticFieldsUnderAnnouncedAbc/)
<!-- c-quadh10-20261207:end -->


<!-- fbexp-20261207:start -->
### FixedBaseExponentialEquationsAndPellToriDecidability

Fixed-base exponential Diophantine equations: with constant coefficients and linear exponents every solution set is an effective finite union of cosets, conditional on the announced effective subspace theorem, and unconditionally when the bases generate a group of rank at most 2 (so Skolem is decidable for rank-2 root groups); quadratic exponents encode multiplication and are undecidable. Applied to Pell tori over polynomial rings: equations at split points alone never give undecidability, so any undecidability below fibre dimension 11 must come from the ramified points. Written proof, not independently audited. [Package](FixedBaseExponentialEquationsAndPellToriDecidability/)
<!-- fbexp-20261207:end -->


<!-- c-pellerh-20261207:start -->
### ProductPellArtinHypothesisFromAnnouncedERH
Writes the deduction, from the announced extended Riemann hypothesis for Dedekind zeta functions (Alpöge and coauthor, Dec 2026, released without proof), of the Artin-type hypothesis (H) on which the repository's decision procedure for product × Pell systems pq = αr + βt, r² − dt² = 1 (non-Lucas branches) depended. The bad events are two central Frobenius elements in the Kummer fields K(ζ_q, ε^{1/q}), these fields are disjoint from each other and from the Frobenius field, and Hooley's sieve gives the exact density (|C(τ)|/[M:Q])·∏(1 − 1/(q(q−1))) > 0; so those systems are decidable conditionally on the announced ERH. The earlier totally-real/CM ERH does not suffice. Written proof, not independently audited. [Package](ProductPellArtinHypothesisFromAnnouncedERH/)
<!-- c-pellerh-20261207:end -->


<!-- c-pellerh-xref-20261207:start -->
### ProductPellArtinHypothesisFromAnnouncedERH (cross-reference update)
The package now records that ProductPellArtinHypothesisUnderAnnouncedERH, written independently at the same time, proves the same theorem with the same density, and lists what each derivation adds (central involution, degree-free Chebotarev error in the middle sieve range, insufficiency of the totally-real/CM ERH). Written proof, not independently audited. [Package](ProductPellArtinHypothesisFromAnnouncedERH/)
<!-- c-pellerh-xref-20261207:end -->


<!-- c-curveladder-20261207:start -->
### SolutionCountLadderOnCurveFibres
On parameter families whose complex fibres are curves, the repository's counting ladder over Z (Inf Π₂, exactly-k d.c.e., finite-fold Π₃) collapses: infinitude of a fibre is decidable unconditionally (Siegel plus genus-0 criteria), finite-fold becomes Π₁-complete (explicit Pell–conic gadget), and exact counts are computable unconditionally in genus ≤ 1 and, conditionally on the announced effective Mordell statement (Alpöge and coauthor, Dec 2026, released without proof), in all genera. The dimension threshold for undecidability of H10(Z) is between 2 and 10 (conditionally), and every repository completeness result needs fibres of dimension ≥ 2 with log-special pieces, so nothing announced conflicts. Written proof, not independently audited. [Package](SolutionCountLadderOnCurveFibres/)
<!-- c-curveladder-20261207:end -->


<!-- fourterm-20261207:start -->
### VariableExponentFourTermEquationsUnderAnnouncedBound
Conditional on the announced four-term height bound (Alpöge and coauthor, Dec 2026, statement without proof): the diagonal equation c1x1^N+...+c4x4^N=0 with the exponent N as an unknown (N >= 7, N != 8) has a computable solution set over every number field; height-zero solutions are periodic in N. Over Z, all non-trivial solutions of a^N+b^N=c^N+d^N with N >= 7, N != 8 satisfy N log max <= ack(13,30), a finite search. Written proof, not independently audited. [Package](VariableExponentFourTermEquationsUnderAnnouncedBound/)
<!-- fourterm-20261207:end -->


<!-- lewpoonen-20261207:start -->
### BinaryPolynomialValueSetsAndTheLewPoonenQuestion
Conditional on the announced FewValues bound (Alpöge and coauthor, Dec 2026, statement without proof), no polynomial in Q[x,y] bounded below on Z^2 has a value set of positive density, which answers the Lew-Poonen question (F(Z^2) = Z>=0?) negatively in every degree; unconditionally only even degree >= 8 was open. The least number of variables of a bounded-below polynomial with image exactly Z>=0 is then 3, attained by x^2+y^2+z^2+z. Written proof, not independently audited. [Package](BinaryPolynomialValueSetsAndTheLewPoonenQuestion/)
<!-- lewpoonen-20261207:end -->


<!-- pelljets-20261207:start -->
### PellFamiliesWithJetConditions
Polynomial Pell equations in a one-parameter family with jet conditions over C[z] (generic fibre dimension 2). In Masser–Zannier case (c) the jet conditions reduce to parity, multiplicative and additive conditions in the exponent, and the class is decidable unconditionally (function-field abc, height machine, effective Maurin). In case (b) a value condition becomes an unlikely intersection in a generalised Jacobian; the parameter set is finite and computable conditionally on the announced Zilber–Pink statement (Alpöge and coauthor, Dec 2026, statement without proof). Higher jets in case (b) lead to additive extensions, outside the announced framework. Written proof, not independently audited. [Package](PellFamiliesWithJetConditions/)
<!-- pelljets-20261207:end -->


<!-- e-orbmordell-20261207:start -->
### EffectiveOrbifoldMordellAndNonSpecialSurfaces
Uses the announced abc over number fields with explicit constants (Alpöge and coauthor, Dec 2026, released without proof) to make Campana's Orbifold Mordell effective, and deduces that integral points on any variety fibred over a curve with general-type orbifold base (inf-multiplicities) lie over finitely many computable base points. Consequences: integral points on affine surfaces with such a fibration are decidable with no rank oracle (rational points relative to ranks), the class is computably enumerable, the Bartsch–Javanpeykar surface A² ∖ {x²y³ = 1} has explicitly computable integral points, and conditionally every undecided affine surface is Campana-special. Reverse direction: the announced abc makes the Weakly Special Conjecture false already for surfaces (known chain via Smeets and Bartsch–Javanpeykar). Written proof, not independently audited. [Package](EffectiveOrbifoldMordellAndNonSpecialSurfaces/)
<!-- e-orbmordell-20261207:end -->


<!-- kzcurves-20261207:start -->
### PolynomialRingsOverNumberFieldsCurveFibres
Hilbert's tenth problem over K[z] (K a number field) for systems whose generic fibre is a curve is Turing-equivalent to two-unknown Diophantine equations over K: z-free systems reduce by evaluation at z = 0, and every non-hyperbolic component is decided outright. Conditionally on the announced effective Mordell statement (Alpöge and coauthor, Dec 2026, statement without proof), it is decidable exactly when Mordell–Weil ranks over K are computable. Fibre dimension 2 already contains rational points on all surfaces over K. Written proof, not independently audited. [Package](PolynomialRingsOverNumberFieldsCurveFibres/)
<!-- kzcurves-20261207:end -->


<!-- e-powerful-20261207:start -->
### PowerfulPolynomialValuesDecidabilityBoundary
Complete decidability map for "F(t) is m-full" (over Z: F(t) = x²y³ and its m-full analogues) in terms of the orbifold type of the roots. General-type types have finitely many solutions with an explicit height bound, conditionally on the announced abc over number fields (Alpöge and coauthor, Dec 2026, released without proof); the non-hyperbolic types are decidable unconditionally and infinite when solvable; the single remaining Euclidean type (e.g. powerful values of quadratics) is reduced to a discriminant-parameter Pell family and left open. Written proof, not independently audited. [Package](PowerfulPolynomialValuesDecidabilityBoundary/)
<!-- e-powerful-20261207:end -->


<!-- effml-20261207:start -->
### EffectiveMordellLangForFinitelyGeneratedGroups
Conditional on the announced effective Faltings statement with its degree bound for special subgroups (Alpöge and coauthor, Dec 2026, statement without proof), Mordell-Lang becomes effective: for a finitely generated subgroup of an abelian variety and a closed subvariety, the intersection is computed as an explicit finite union of cosets; rational points are computable relative to a Mordell-Weil oracle. Frontier for vector group times abelian part: no vector factor decidable, eleven vector coordinates undecidable, one vector coordinate with a torus is the first open cell; division hulls stay out of reach. Written proof, not independently audited. [Package](EffectiveMordellLangForFinitelyGeneratedGroups/)
<!-- effml-20261207:end -->


<!-- zptori-20261207:start -->
### AnnouncedZilberPinkForTori
The announced Lean Zilber–Pink statement (Alpöge and coauthor, Dec 2026, statement without proof) is checked on the torus datum: with u = 0 its special subvarieties are exactly torsion cosets of subtori. Conditionally on it, X in G_m^N with exponents at most E has at most ack(26, 2E + N + 2) points of X^oa in subgroups of codimension greater than dim X, and these are computable via the Bombieri–Masser–Zannier structure theorem and Habegger's bounded height theorem. Application: Pell families with value conditions over higher-dimensional parameter spaces. Written proof, not independently audited. [Package](AnnouncedZilberPinkForTori/)
<!-- zptori-20261207:end -->


<!-- e-heightgap-20261207:start -->
### AnnouncedHeightLowerBoundsTorsionAndRanks
Reads the announced Lang–Silverman, height-gap, regulator and Frey height statements (Alpöge and coauthor, Dec 2026, released without proof) exactly. The height-gap clause at rank 0 already contains uniform boundedness of torsion for all abelian varieties over number fields. Every announced clause about points is a lower bound or a count, while ranks are computable exactly when regulators can be bounded from above, so the announcement does not compute ranks; family-level consequences (rank jumps, the congruent-number stratum, genus-g families with many points) are recorded. Written proof, not independently audited. [Package](AnnouncedHeightLowerBoundsTorsionAndRanks/)
<!-- e-heightgap-20261207:end -->


<!-- multiquad-20261207:start -->
### MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc
Extends Pasten–Vidaux from one rank-stable elliptic curve over Q to several Weil-restricted curves over subfields, each rank-stable only in a relative extension: a subfield version of their Galois step plus a norm/finite-difference approximation lemma. With Zywina's quadratic rank stability over arbitrary number fields, Z is Diophantine in every multiquadratic field, conditional on the announced abc over number fields (Alpöge and coauthor, Dec 2026) and Bhargava–Burungale. For cubic, cyclic l-power and S_n fields the remaining input is exactly one rank-stable abelian variety over Q. Written proof, not independently audited. [Package](MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc/)
<!-- multiquad-20261207:end -->


<!-- e-specialstrata-20261207:start -->
### SpecialStrataOfThreeProductAndBilinearSystems
Applies effective Orbifold Mordell (conditional on the announced abc, Alpöge and coauthor, Dec 2026, released without proof) to BLIN_3 and H_3. Conditionally, BLIN_3 reduces to ranks plus LOGRAT on Campana-special log rational surfaces only (previously all κ̄ ≤ 1 ones). The residual H_3 surface strata are log Calabi–Yau: product × Pell is a quartic del Pezzo minus a 4-cycle of lines (maximal boundary, Markoff class) and generic full pencils have smooth genus-one boundary, so all are special and untouched. Universal one-parameter families cannot have a general-type orbifold base. Written proof, not independently audited. [Package](SpecialStrataOfThreeProductAndBilinearSystems/)
<!-- e-specialstrata-20261207:end -->


<!-- pellfd2-20261207:start -->
### PellToriFibreDimensionTwoDecidable
Products of two scaled Pell tori over polynomial rings (base equations in the indices, links between an index and Pell values of the other, split equations) form a decidable class, conditional on the announced effective Siegel statement (Alpöge and coauthor, Dec 2026, statement without proof); this proves the fibre-dimension-2 conjecture of FixedBaseExponentialEquationsAndPellToriDecidability. Unconditionally decidable when hyperbolic components have genus at most 1, or when the system contains a graph-type link. Hence the Pell-exponential undecidability threshold is at least 3 (conditionally). Written proof, not independently audited. [Package](PellToriFibreDimensionTwoDecidable/)
<!-- pellfd2-20261207:end -->


<!-- uniformdefs-20261207:start -->
### UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields
Unconditional: no single Diophantine formula defines Z in all totally real number fields, in all number fields with a real place, or in all fields with a split prime over p (persistence to Q^tr, real-closed and p-adically closed algebraic fields, which are decidable). Against the announced uniform abc over all number fields (Alpöge and coauthor, Dec 2026): exact accounting of rank stability, abc constants and Northcott over infinite fields; over Q^ab both rank stability and Northcott fail, so the Pasten–Vidaux mechanism cannot reach it. Written proof, not independently audited. [Package](UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields/)
<!-- uniformdefs-20261207:end -->


<!-- recdiv-20261207:start -->
### DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace
Divisibility between linear-recurrence terms against the announced effective subspace theorem (Alpöge and coauthor, Dec 2026, statement without proof): whether the Corvaja-Zannier structural case holds is decidable by algebra in the ring of exponential polynomials; otherwise the solution set is finite and (conditionally) computable, so one-index divisibility reduces exactly to polynomial-index divisibility P(n) | K(n). For two indices the large-divisor part is finite and computable (conditional effective gcd bound), each fixed-m slice is periodic, and the residue is a uniform Skolem-modulo-u_m problem that no height bound controls. Written proof, not independently audited. [Package](DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace/)
<!-- recdiv-20261207:end -->


<!-- threeunk-20261207:start -->
### ThreeUnknownEquationsDecidableOutsideDegreeThree
Degree threshold for Hilbert's tenth problem in three unknowns under the announced effective Lang–Vojta statements (Alpöge and coauthor, Dec 2026): a degree-d surface with smooth closure and smooth curve at infinity is log general type iff d ≥ 4, so solvability, infinitude and counts are decidable there; degree ≤ 2 is known, degree 3 (log Calabi–Yau, e.g. sums of three cubes) is untouched. Corollary: a degree ≥ 4 three-variable polynomial with undecidable value set must have a singular leading-form curve. Written proof, not independently audited. [Package](ThreeUnknownEquationsDecidableOutsideDegreeThree/)
<!-- threeunk-20261207:end -->


<!-- buchiunif-20261207:start -->
### BuchiProblemUniformOverNumberFields
From the announced uniform Bombieri–Lang statement (Alpöge and coauthor, Dec 2026; conjunct Lang, bound ack(23, σ+1) uniform over fields of degree ≤ σ) and Vojta's curve classification on the Büchi surface: every Büchi sequence of length ≥ ack(23, σ+1)+8 in any number field of degree ≤ σ is trivial. Hence one field-independent positive-existential definition of multiplication from addition and squares; the positive-existential theory of (K; 0, 1, +, Sq) is Σ₁-complete for Q, quadratic and multiquadratic fields (with announced abc and Bhargava–Burungale). Written proof, not independently audited. [Package](BuchiProblemUniformOverNumberFields/)
<!-- buchiunif-20261207:end -->


<!-- x01-index-20261207:start -->
### AnnouncedAbcCrossoverIndexAndDependencyWeb
Index of every package combining the December 2026 announced statements (abc over Q and number fields, effective Mordell, Lang-Vojta, Zilber-Pink, ERH, ...) with the Hilbert tenth / product-system project, with the abc dependency web and the walls (ranks, Campana-special / log Calabi-Yau, Q^ab, finite-fold). Via Elkies and Surroca, the decidability content of the announced effective Mordell and Siegel statements follows from the announced abc, so two-unknown equations over Z and N are decidable conditional on abc over Q alone, and eight earlier results move onto abc alone. Written proof, not independently audited. [Package](AnnouncedAbcCrossoverIndexAndDependencyWeb/)
<!-- x01-index-20261207:end -->


<!-- vexpfermat-20261207:start -->
### VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc
Under the announced abc inequality with explicit tower constant, Pillai's equation x^m - y^n = k with all four unknowns has every solution below K_5^36 |k|^42, Fermat-Catalan and Beal become checks below explicit bounds, and a degree-uniform bound holds over number fields. The variable-exponent generalised Fermat problem a x^p + b y^q = c z^r is shown Turing equivalent to its three Euclidean cells (genus-one twists of j = 0, 1728 curves, containing Sylvester's cube-sum problem). Written proof, not independently audited. [Package](VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc/)
<!-- vexpfermat-20261207:end -->


<!-- ternary-rq-20261207:start -->
### ThreeProductTernaryRealQuadraticCase
The last open case of the three-product stratum γpq = L(x) + c₁, Q₃(x) = αp + βq + c (fibres: ternary quadrics with a fixed real quadratic splitting field) is decidable: either an inert prime dividing q − a steers the Brauer class, or the class is silent off an explicit finite set of primes and the obstruction is a decidable local reciprocity condition there. No Riemann hypothesis is used. Written proof, not independently audited. [Package](ThreeProductTernaryRealQuadraticCase/)
<!-- ternary-rq-20261207:end -->


<!-- threetermrad-20261207:start -->
### ThreeTermExponentialEquationsAndRadicalDefectUnderAnnouncedAbc
Under the announced abc inequality, three-term exponential equations whose terms are constants times S-units with variable exponents times variable powers x^q are bounded explicitly whenever the radical defect (sum of reciprocal active exponents) is below 1; their solution sets are Presburger and inert in systems. The residue is exactly four patterns (free linear term, two squares, spherical, Euclidean), where abc is provably blind. Consequently abc moves neither bound on the repository's Pell-exponential threshold nu_exp. Written proof, not independently audited. [Package](ThreeTermExponentialEquationsAndRadicalDefectUnderAnnouncedAbc/)
<!-- threetermrad-20261207:end -->


<!-- m01-ratnp-20261207:start -->
### RationalPointsOnHigherGenusCurvesInNP
The explicit height bound announced by Alpöge and collaborator (December 2026, AllDegrees.Mordell) is polynomial in degree, coefficient height, field degree and log-discriminant jointly. Hence deciding whether a plane curve of genus at least 2 has a point over a number field is in NP, uniformly over all number fields, and all points can be listed in exponential time (time 2^O(n) for fixed degrees). Unconditionally, the bound must be at least linear in delta*H and in log|D_K|, so its shape is optimal up to the delta-exponent. Written proof, not independently audited; uses announced theorems whose full proofs are not yet public. [Package](RationalPointsOnHigherGenusCurvesInNP/)
<!-- m01-ratnp-20261207:end -->


<!-- boundedfold-20261207:start -->
### BoundedFoldVersusFiniteFoldOnCurveFamilies
On curve families (every fibre of dimension at most 1), bounded-fold is Sigma_2-complete over Z, already for genus-0 fibres xy = 2^n, while over Q it coincides with finite-fold and is Pi_1-complete with an explicit fold bound, using the uniform Mordell count announced by Alpoge and collaborator (full proof not yet public). Unconditionally, "bounded-fold = finite-fold over Q" is equivalent to the weak uniformity conjecture; the announced Model part gives Caporaso-Harris-Mazur strong uniformity up to F-isomorphism. Written proof, not independently audited. [Package](BoundedFoldVersusFiniteFoldOnCurveFamilies/)
<!-- boundedfold-20261207:end -->


<!-- koiran-erh-20261207:start -->
### HilbertNullstellensatzInAMUnderAnnouncedERH
Koiran's proof that Hilbert's Nullstellensatz is in AM uses GRH only for the Dedekind zeta function of one non-Galois field per instance, so HN, DIM, the parametric Nullstellensatz and tensor rank over C are in AM conditional only on the announced ERH (no Artin holomorphy). Using only Lean-verified Dirichlet GRH, an NP-hard promise version (zero-dimensional systems with a solution over Q^ab) is in promise-AM. Written proof, not independently audited. [Package](HilbertNullstellensatzInAMUnderAnnouncedERH/)
<!-- koiran-erh-20261207:end -->


<!-- h3-bounds-20261207:start -->
### ThreeProductSearchBoundsAndGRH
Accounting of where the Riemann hypothesis enters the decision procedures for three-product systems: the auxiliary Chebotarev step is replaced by an elementary Schur-prime argument, Lean-verified Dirichlet GRH only improves the least-prime exponent, and an unconditional search bound follows from Linnik and Dietmann's small solutions. Dirichlet GRH does not give the Artin-type hypothesis for product × Pell by Hooley's method; general product × Pell stays open under any GRH. Written proof, not independently audited. [Package](ThreeProductSearchBoundsAndGRH/)
<!-- h3-bounds-20261207:end -->


<!-- x03-pellseeds-20261207:start -->
### PowerfulValuesOfQuadraticsAndPellSeeds
When is a quadratic polynomial powerful? Unconditionally: apart from an explicit finite set, F(t) is powerful for some t iff a good seed exists (local conditions plus a Pell unit whose coefficient avoids the simple primes of F(t0)); then there are >> log x solutions, the obstruction is an Ankeny-Artin-Chowla-type congruence, and a decidable Richaud-Degert criterion covers many F. Conditionally on the announced abc, every system of m-full conditions on one integer unknown is decided except exactly this residue, which reduces to a local-global conjecture extending De Koninck-Doyon-Luca. Written proof, not independently audited. [Package](PowerfulValuesOfQuadraticsAndPellSeeds/)
<!-- x03-pellseeds-20261207:end -->


<!-- classgroups-norm-20261207:start -->
### ClassGroupsNormEquationsAndTheTwoRiemannHypotheses
Splits the classical GRH inputs for class groups, units and integral norm equations between the Lean-verified Dirichlet GRH and the announced ERH for Dedekind zeta functions. Lower bounds on class numbers ("h_F >= m" in NP, class number one in coNP) need only GRH for zeta_F, so for abelian fields they rest on the Lean-verified statement. Class-group generation, NP ∩ coNP class groups and a new bounded-omega co-certificate for integral norm equations are conditional on the announced ERH. Neither statement moves the definability of Z in number fields: the missing input there is central non-vanishing of twisted elliptic L-functions. Written proof, not independently audited. [Package](ClassGroupsNormEquationsAndTheTwoRiemannHypotheses/)
<!-- classgroups-norm-20261207:end -->


<!-- artin-hecke-erh-20261207:start -->
### ArtinAndHeckeGRHFromAnnouncedERH
What the announced Extended Riemann Hypothesis (Alpöge and coauthor, Dec 2026, statement only) gives beyond Dedekind zeta: GRH for every finite-order Hecke L-function, and zeros and poles of every Artin L-function confined to the critical line, without Artin holomorphy; with the announced Artin holomorphy statement, full Artin GRH (which, given ERH, only excludes poles on the line). Effective Chebotarev needs ERH alone. The Lean-verified Dirichlet GRH covers exactly the abelian-over-Q layer, and Weinberger's bounded-exponent class-group theorem now rests on it. Written proof, not independently audited. [Package](ArtinAndHeckeGRHFromAnnouncedERH/)
<!-- artin-hecke-erh-20261207:end -->


<!-- m01-intnp-20261207:start -->
### IntegralPointsThueMahlerAndTwoUnknownComplexity
Using the effective Siegel theorem announced by Alpöge and collaborator (December 2026, AllDegrees.Siegel), whose bound is polynomial in all inputs, S-integral points on hyperbolic affine curves, Thue equations and Thue-Mahler equations (form, constant and primes in the input) all have polynomial-size solutions, so their solvability is in NP. The package also gives an explicit Lang-Hall bound |x| <= (e max(1,|a|,|b|))^(3^(2^420)) for integral points on elliptic curves. With Manders-Adleman and Lagarias, two-unknown equations over N are NP-complete on every class avoiding genus-0 components of degree >= 3 with at most two places at infinity. Written proof, not independently audited; uses announced theorems whose full proofs are not yet public. [Package](IntegralPointsThueMahlerAndTwoUnknownComplexity/)
<!-- m01-intnp-20261207:end -->


<!-- curvestrata-20261207:start -->
### UniformCountsOnCurveStrataOfProductSystems
Instances of H_n (linear systems with n product constraints) whose solution set is a curve are isomorphic to curves of degree at most 2^n in 3n coordinates; using the uniform Mordell count announced by Alpoge and collaborator (full proof not yet public), solutions on genus >= 2 components are bounded by a function of n alone, while over Z genus-0 and genus-1 strata have unbounded finite counts. Mordellic instances have at most ack(23,3n+1) rational solutions (announced uniform Bombieri-Lang), and over Q finite-fold equals bounded-fold for families with general-type surface fibres. Written proof, not independently audited. [Package](UniformCountsOnCurveStrataOfProductSystems/)
<!-- curvestrata-20261207:end -->


<!-- realplace-hn-20261207:start -->
### ModPSolvabilityRealPlaceAndFunctionRingNullstellensatz
The constant-coefficient fragment of Hilbert's tenth problem over C[z], entire, real-analytic, smooth and continuous functions of one complex variable is exactly Hilbert's Nullstellensatz (NP-hard, in CH, in AM under the announced ERH); bounded-degree H10 over C[z] is equivalent to it, while fibre-dimension-0 instances need degree up to 2^(n-1). For zero-dimensional systems, real solvability is determined by the set of primes of mod-p solvability up to density zero (2-adic solvability is not), with an explicit small non-solvability prime under the announced ERH. Written proof, not independently audited. [Package](ModPSolvabilityRealPlaceAndFunctionRingNullstellensatz/)
<!-- realplace-hn-20261207:end -->


<!-- m04-fielduniform-20261207:start -->
### FieldUniformTwoUnknownEquationsAndRankDegrees

Using Alpöge's announced effective Mordell theorem (EffectiveMordell.lean `Plane`), Hilbert's tenth problem for curves (systems with zero set of dimension at most 1) over all number fields at once is Turing-equivalent to computing elliptic-curve ranks over number fields, and is bounded by ranks of abelian varieties over Q (Weil restriction). Each two-unknown problem D_2(K) is c.e. of the degree of {rank >= r}, so it is complete iff ranks compute 0'. The explicit log|disc K| term gives height-discriminant comparability for bounded-degree points, computability of bounded-discriminant points, an explicit power lower bound for squarefree parts of binary form values, and a sharpness check (the disc term must be linear). Written proof, not independently audited. [Package](FieldUniformTwoUnknownEquationsAndRankDegrees/)
<!-- m04-fielduniform-20261207:end -->


<!-- x03-consecutive-20261207:start -->
### ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc
Explicit consequences of the announced abc over Q for m-full numbers: three consecutive powerful numbers lie below tower(3,126)^8; fixed differences of m1-full and m2-full numbers are finite with explicit bound unless (m1,m2) = (2,2); coprime a+b=c with a, b, c of hyperbolic fullness type are all below tower(3,582)^1764, uniformly. Each finite/infinite boundary is exact, matching known infinite families (Pell, McDaniel, Nitaj-Cohn, Beukers). Written proof, not independently audited. [Package](ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc/)
<!-- x03-consecutive-20261207:end -->


<!-- v01-manyunknowns-20261207:start -->
### IntegralPointsInManyUnknownsUnderAnnouncedLangVojta
CONDITIONAL on the announced effective Lang–Vojta statement (Alpöge and coauthor, Dec 2026; BombieriLangHeights, LogarithmicHeights.Special). Integral points on any log-general-type affine variety are, beyond an explicit height bound, confined to a computable proper closed subset that does not depend on the number field or S. Iterated, this gives a computable exceptional set for every affine W. For every n, H10 in n unknowns over Z (or N) is decidable iff integral points on non-log-general-type varieties of dimension 2..n−1 in A^n are. Degree thresholds: smooth-at-infinity hypersurfaces are log general type iff d ≥ n+1, but from 5 unknowns on such hypersurfaces can contain the sums-of-three-cubes surface. Written proof, not independently audited. [Package](IntegralPointsInManyUnknownsUnderAnnouncedLangVojta/)
<!-- v01-manyunknowns-20261207:end -->


<!-- m03-sharpabc-20261207:start -->
### SharpMordellClausesAbcHallAndOptimality
Reads the announced Sharp Mordell statement (Alpöge and collaborator, announced December 2026; full proof not yet public) clause by clause. Its genus-0 four-point clause is exactly uniform abc over number fields and is implied by the separately announced abc statement. Its fixed-curve clauses reduce to abc by van Frankenhuijsen, and its genus-1 clauses give Hall's conjecture with the radical and a Szpiro bound weaker than abc by a factor 2. Only uniformity in moduli is new. Optimality checks pass. Written proof, not independently audited. [Package](SharpMordellClausesAbcHallAndOptimality/)
<!-- m03-sharpabc-20261207:end -->


<!-- grh-dependency-table-20261207:start -->
### GRHDependencyTableForArithmeticDecisionResults
Sorts about 45 GRH-conditional decision and complexity results of this repository and the literature it uses by the input actually needed: the Lean-verified Dirichlet GRH (Alpöge with Claude, Nov 2026), or the announced ERH (Alpöge and coauthor, Dec 2026, statement only). Every hypothesis found is implied by one of the two; the announced Artin holomorphy and GRH for L(E,s) are never needed. The gap between the two inputs is structural (generic S_n fields in Koiran's HN in AM, dihedral class fields, Kummer fields), and class-group-based rank certificates extend to all discriminant signs under ERH. Written proof, not independently audited. [Package](GRHDependencyTableForArithmeticDecisionResults/)
<!-- grh-dependency-table-20261207:end -->


<!-- v03-langexc-20261207:start -->
### LangExceptionalSetOfGeneralTypeHypersurfaces
Reads the exceptional set of the announced BombieriLangHypersurface statement: an explicit, field-independent union of bounded-size hypersurface sections. Conditionally on it, every potentially dense subvariety lies there, so every smooth surface of degree at least 5 in P^3 has finitely many curves of geometric genus at most 1 with an explicit degree bound (open unconditionally), Lang's exceptional set is computable in dimension at most 3, and smooth quaternary forms of degree at least 5 are decidable relative to two-variable H10; quinary forms of degree at least 6 reduce to non-normal complete-intersection surfaces. Written proof, not independently audited. [Package](LangExceptionalSetOfGeneralTypeHypersurfaces/)
<!-- v03-langexc-20261207:end -->


<!-- x02-orbfib-20261207:start -->
### OrbifoldFibrationsOfThreeProductSurfaces
Every fibration of an H_3 surface instance (two quadrics in four unknowns) whose Campana orbifold base is of general type has fibre multiplicities 1 or 2 with inf = gcd, at most two double fibres and at least two boundary points, so Baker's method decides it unconditionally; the product x Pell stratum (all parameters) and generic full pencils have no such fibration at all. Hence the announced abc, through effective Orbifold Mordell, decides no H_3 surface that unconditional methods do not: the exact list is empty. Written proof, not independently audited. [Package](OrbifoldFibrationsOfThreeProductSurfaces/)
<!-- x02-orbfib-20261207:end -->


<!-- x02-powpell-20261207:start -->
### PowerfulPellCoordinatesInProductSystems
Conditionally on the announced abc over Q, every solution of r^2 - d t^2 = ±1 with t powerful has |t| < 32 d^7 tower(3,126)^8 (and |r| < 32 d^5 tower(3,126)^8 for r powerful), so this 5-product family is decidable uniformly in d; the qualitative finiteness is the known Ribenboim-Walsh implication. In the family "Pell conic + coordinate equal to a monomial", abc is essential exactly when all exponents are at least 2 with gcd 1, first at 5 products; squares and cubes are decided by Baker. Written proof, not independently audited. [Package](PowerfulPellCoordinatesInProductSystems/)
<!-- x02-powpell-20261207:end -->


<!-- v01-hyperbolic-20261207:start -->
### GenericHyperbolicEquationsUnderAnnouncedHeights
CONDITIONAL on the announced effective "hyperbolic implies Mordellic" statements (Alpöge and coauthor, Dec 2026; BombieriLangHeights, ProjectiveHeights.Hyperbolic and LogarithmicHeights.Hyperbolic), combined with the unconditional hyperbolicity theorems of Brotbek, Deng, Demailly and Brotbek–Deng. Consequences: H10 over Z, N, Q and every number field is decidable on a dense Zariski-open set of polynomials of degree d ≥ ⌊(e(N−1))^{2N}/3⌋ in N unknowns, for every N. General forms of high degree satisfy a many-variable Thue theorem (F(x) = m has finitely many computable solutions, with a radical height bound). Superelliptic equations y^d = f(x_1..x_n) have computable rational points. The open band of shapes left without a generic decision procedure is mapped. Written proof, not independently audited. [Package](GenericHyperbolicEquationsUnderAnnouncedHeights/)
<!-- v01-hyperbolic-20261207:end -->


<!-- m04-maninslices-20261207:start -->
### ManinBilinearSystemsCurveSlices

Manin's Q-BLIN(B) systems carry a free G_m-action, so solution sets are stratified by quotient dimension qdim. Using Alpöge's announced effective Mordell theorem (EffectiveMordell.lean `Plane`), rational solvability with qdim <= 1 is <=_T RANK(Q) for every B, and Turing-equivalent to RANK(Q) for B = multiplication (BL_Q(mult) and BL_Z(mult) are m-equivalent to H10(Q), H10(Z) with qdim = dim). Over Z, using `AllDegrees.Siegel` (EffectiveMordellSharp.lean), the qdim <= 1 slice is decidable for every B up to one explicit Pell-recurrence divisibility residue; thresholds 1 <= d*_Z(mult) <= 10. Written proof, not independently audited. [Package](ManinBilinearSystemsCurveSlices/)
<!-- m04-maninslices-20261207:end -->


<!-- ubl-counts-20261207:start -->
### UniformBombieriLangCountSpectraBeyondCurves

Conditional on the announced UniformBombieriLang statement (Alpöge and coauthor, Dec 2026): on the class of varieties whose every subvariety of dimension at least 2 dominates a variety of general type (e.g. surfaces of general type, smooth surfaces of degree at least 5 in A^3), finite rational-point counts are bounded by an explicit M(sigma), infinitude is Sigma_1, and finite-fold equals bounded-fold (Pi_1-complete) on such families. Also: the announced UniformBombieriLang implies the announced UniformMordellCount. Written proof, not independently audited. [Package](UniformBombieriLangCountSpectraBeyondCurves/)
<!-- ubl-counts-20261207:end -->


<!-- m03-sterility-20261207:start -->
### SharpMordellInFamiliesSterilityAndPellParameters
Specialising the announced Sharp Mordell height bound (Alpöge and collaborator, announced December 2026; full proof not yet public) to a family of curves bounds fibre points by the truncated counting function of the parameter. Combined with the canonical class inequality, this can prove finiteness on a fibred surface only when the parameter orbifold is hyperbolic, and then the parameters are already finite. So product × Pell and other Pell-parameter, integer-parameter and S-unit-parameter strata are untouched. Pell values that are m-th powers (m ≥ 2) are bounded polynomially in d, uniformly in m: log y ≤ (3/4+ε) log d + C for m ≥ 3. Written proof, not independently audited. [Package](SharpMordellInFamiliesSterilityAndPellParameters/)
<!-- m03-sterility-20261207:end -->


<!-- v03-bddeg-20261207:start -->
### BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces
Checks that the bounded-degree clause of the announced BombieriLangHypersurface statement follows from its height clause with the announced constants (the first size term exactly pays for the exceptional polynomials), so the two are consistent. Conditionally: points of bounded degree and discriminant lie on explicit hypersurfaces, and rational line sections of general-type hypersurfaces cut out fields whose discriminant grows like a power of the line height outside an explicit divisor. Unconditional density-degree constructions for hypersurfaces, and a higher-dimensional Debarre-Klassen conjecture left open. Written proof, not independently audited. [Package](BoundedDegreePointsAndDensityDegreeSetsOfHypersurfaces/)
<!-- v03-bddeg-20261207:end -->


<!-- integer-term-sections-20261207:start -->
### IntegerTermSectionsOfDiophantineRepresentations
Tests a proposed route to P vs NP through NP = D: treat witness-finding as a section of the Diophantine family by integer terms and climb by term strength. The bottom rung collapses. Any section by cases makes the set quantifier-free definable, so with +, −, ·, bit length and smash, no Diophantine representation of any set that alternates superpolynomially within one input length, parity included, has a section, and the fibres play no role. Adding floor division lands exactly at uniform TC⁰ (open). Every Diophantine set also has a representation with non-special fibres, so "NP-hard fibres are special" fails as stated. Negative result; written proof, not independently audited. [Package](IntegerTermSectionsOfDiophantineRepresentations/)
<!-- integer-term-sections-20261207:end -->


<!-- hn-band-ubl-20261207:start -->
### ProductSystemsBandUnderUniformBombieriLang

Generic product systems H_n of shape k: the solution variety is a complete intersection of n quadrics with canonical singularities, of general type exactly for n+1 <= k <= 2n-2. Conditional on the announced UniformBombieriLang statement (Alpöge and coauthor, Dec 2026): uniform counts at k = n+1 and degeneracy of rational solutions on the general-type shapes; the shapes k = 2n-1, 2n stay untouched. Conditional on the announced logarithmic heights statement: generic H_n at k = n+2 (log general type, n-cube boundary) is decidable for all n >= 3. Written proof, not independently audited. [Package](ProductSystemsBandUnderUniformBombieriLang/)
<!-- hn-band-ubl-20261207:end -->


<!-- v02-campana-plane-20261207:start -->
### CampanaPointsOnPlaneOrbifoldsInSixProductSystems
Conditionally on the announced truncated Vojta inequality (VojtaConjecture.lean, statement released without proof), integer pairs (a, b) at which a smooth cubic F(a, b) with squarefree leading form takes a nonzero 4-full value lie on an explicit curve or have explicitly bounded height; in general this holds whenever deg F·(1 − 1/m) > 2 for m-full values. The six-product system F(a, b) = c⁴d⁵ is solved up to a single Euclidean (2, 2) oracle for one unknown. It is not of log general type, and no polynomial pencil gives it a general-type orbifold base, so the two-dimensional truncated inequality is used essentially. m* is unchanged. Written proof, not independently audited. [Package](CampanaPointsOnPlaneOrbifoldsInSixProductSystems/)
<!-- v02-campana-plane-20261207:end -->


<!-- m05-cwdescent-20261207:start -->
### ChevalleyWeilDescentAndAnnouncedMordellHeights

The announced degree-uniform effective Mordell bound (root-discriminant form) makes Chevalley-Weil descent twist-free: the announced Siegel clause follows from the Mordell clause with the same S-term, and the Fermat quartic gives an explicit weak abc over every number field (radical coefficient 4^(2^420+1), degree term (1+log 16d)^(2^55)). Points of large height on genus >= 2 curves generate fields of large root discriminant. Written proof, not independently audited. [Package](ChevalleyWeilDescentAndAnnouncedMordellHeights/)
<!-- m05-cwdescent-20261207:end -->


<!-- m06-pellexp-20261207:start -->
### TwoUnknownPellExponentialEquationsOverTheIntegers
One equation P(t, n, X_n(t), Y_n(t)) = 0 in the base t and the index n of a polynomial Pell family (including the MRDP family a^2 - 1, and rational bases such as t^n) reduces, by a dominance bound on n that is independent of t, to integer points on one plane curve; the problem is equivalent to two-unknown Diophantine equations over Z and is decidable using the announced effective Siegel theorem (Alpöge and collaborator, Dec 2026). One auxiliary unknown already contains all three-unknown equations. Written proof, not independently audited. [Package](TwoUnknownPellExponentialEquationsOverTheIntegers/)
<!-- m06-pellexp-20261207:end -->


<!-- v02-logcy-20261207:start -->
### TruncatedVojtaOnLogCalabiYauProductStrata
No statement in the announced Vojta / Bombieri-Lang family (Lean statements released without proof) decides a generic product-system stratum of e quadrics in s unknowns with 2e <= s: log canonical log Calabi-Yau and log Fano strata admit no general-type Campana orbifold fibration over a base of any dimension. In particular the 2-, 3- and 4-dimensional H_3 strata are untouched, and 3 <= m* <= 99 is unchanged. Conditionally on the truncated Vojta inequality, integral points of the product x Pell surface satisfy a uniform radical inequality in pq off an explicit curve. The surface becomes decidable when p and q are both m-full, but not when only one of them is. Written proof, not independently audited. [Package](TruncatedVojtaOnLogCalabiYauProductStrata/)
<!-- v02-logcy-20261207:end -->


<!-- quartic-torus-norms-20261207:start -->
### SelfDegreesOfAQuarticMappingTorusAreNorms
The self-degree set of the 5-dimensional mapping torus with monodromy polynomial x^4 - x + 1 is exactly the norm set of the ring of integers of Q(alpha), a totally complex S_4 quartic field of discriminant 229 and class number one. A positive n is a self-degree iff its valuations are even at primes where x^4 - x + 1 splits into two quadratics and divisible by 4 where it is irreducible; membership in the associated half-cofinite degree set is in NP and coNP. No Riemann hypothesis is needed. Written proof, not independently audited. [Package](SelfDegreesOfAQuarticMappingTorusAreNorms/)
<!-- quartic-torus-norms-20261207:end -->


<!-- npcert-20261207:start -->
### NPCertificatesForAbcDecidableEquations
Conditional on the announced abc statements (over Q and degree-uniform over number fields), S-unit equations, Thue and Thue-Mahler equations with the form in the input, integral points on superelliptic curves, Mordell and Weierstrass curves (Hall-Lang with exponent 577), and the hyperbolic-triangle class of rational-point and m-full value problems all have solutions of polynomial bit length, hence lie in NP; S-unit equations over Q with boundedly many primes are in P. Outside the triangle condition (Pell type) minimal solutions are exponentially long. Written proof, not independently audited. [Package](NPCertificatesForAbcDecidableEquations/)
<!-- npcert-20261207:end -->


<!-- hpdensity-20261207:start -->
### HassePrincipleDensitiesForThreeProductFibres
Counts locally soluble and solvable fibres of the ternary and free strata of three-product systems: in the moving case all but O(X^{1/2+eps}) locally soluble fibres are solvable (finitely many in the generic case), a solvable fibre exists without any Dirichlet prime at the D-GRH exponent unconditionally, and positive-density failures occur only in the D-supported constant-splitting shapes. Every Galois input is quadratic, so the Lean-verified Dirichlet GRH covers every GRH-type refinement and only sharpens two thresholds; the announced ERH is never needed. Written proof, not independently audited. [Package](HassePrincipleDensitiesForThreeProductFibres/)
<!-- hpdensity-20261207:end -->


<!-- m05-descentbarrier-20261207:start -->
### EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata

Etale descent preserves log Kodaira dimension and specialness, so descent to the announced effective Mordell bound reaches exactly the hyperbolic curves and nothing special. P^2 minus a smooth curve is log general type from degree 4 but descent-reachable only from degree 5 (degree 4 covers are del Pezzo and K3). Every H_3 stratum and the BLIN_3 special residue are descent-proof: no stratum is newly decided. Written proof, not independently audited. [Package](EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata/)
<!-- m05-descentbarrier-20261207:end -->


<!-- m08-superelliptic-20261207:start -->
### SuperellipticAndFermatQuarticBoundsForUnitAndThueMahlerEquations
The announced Superelliptic and SmoothPlane height bounds (exponent 2*10^8 d) applied via Fermat-quartic and (2,5) covers: unit equations in f.g. groups bounded linearly in the generator heights with double-exponential constants, at most 10^(r+1)*ack(11,d+7) solutions, and Thue-Mahler / perfect-power values of binary forms with superelliptic constants. Euclidean powerful-value cells, type (2,2) included, are shown Mordell-blind (chi = 0 covers; Campana slope barrier). Written proof, not independently audited. [Package](SuperellipticAndFermatQuarticBoundsForUnitAndThueMahlerEquations/)
<!-- m08-superelliptic-20261207:end -->


<!-- vojtabdeg-20261207:start -->
### VojtaBoundedDegreeClausesOnCurvesAndUniformity
Reads the bounded-degree and degree-uniform clauses of the announced VojtaConjecture.lean (explicit, r-dependent exceptional set; polylog-weakened uniform clause) and checks them against Levin's 2010 constraints (consistent). Conditionally on the bounded-degree clause: curve points over all fields of degree <= r computable with height linear in logRoot F; smooth plane curves of degree delta have finitely many, computable points of degree e < (delta-1)/2. Flags an unresolved possible conflict with Masser (2002) on the coefficient-1 truncated form. Written proof, not independently audited. [Package](VojtaBoundedDegreeClausesOnCurvesAndUniformity/)
<!-- vojtabdeg-20261207:end -->


<!-- primroot-erh-20261207:start -->
### PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH
Prime fields with a predicate G for primitive roots: an unconditional type theorem shows each closed sentence's Boolean type of non-primitive roots lies in an explicit computable family, so every 'finitely many p' verdict is unconditional. Under the announced ERH (Hooley-Matthews-Lenstra method, non-abelian Kummer fields, so the Lean-verified Dirichlet GRH does not suffice) every type in the family has positive density, making the closed 'infinitely many p' theory decidable with a zero-one density law. Written proof, not independently audited. [Package](PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH/)
<!-- primroot-erh-20261207:end -->


<!-- aux-primes-20261207:start -->
### AuxiliaryPrimeChoicesAndTheTwoRiemannHypotheses
Census of every auxiliary prime chosen in the Manin / Hilbert-tenth series: each is elementary, in a fixed field, abelian (Lean-verified Dirichlet GRH improves an exponent only) or Kummer-cyclotomic (only the announced ERH helps, from doubly exponential to polynomial in the modulus), so no decision procedure changes complexity class. The Dirichlet prime sequence of the Galois-source construction is forced to be doubly exponential under any hypothesis but is removable via degree-q subfields of Q(zeta_{q^2}). Written proof, not independently audited. [Package](AuxiliaryPrimeChoicesAndTheTwoRiemannHypotheses/)
<!-- aux-primes-20261207:end -->


<!-- primedeg-20261207:start -->
### PrimeDegreeFieldsAndTheReachOfRankStability
Conditional on the announced abc over number fields, Bhargava-Burungale and Mazur-Rubin rank stability in cyclic prime-degree extensions: Z is Diophantine in every number field of prime degree (all cubic fields, all S_p- and A_p-fields of prime degree) and in composita of such fields with disjoint Galois closures. The reach of the Weil-restriction method is determined exactly: quadratic inputs reach exactly the multiquadratic fields; reached fields have only abelian squarefree-exponent Galois subfields; cyclic l^n, Galois S_3-sextic, non-biquadratic quartic and composite-degree S_n/A_n fields are out of reach. Written proof, not independently audited. [Package](PrimeDegreeFieldsAndTheReachOfRankStability/)
<!-- primedeg-20261207:end -->


<!-- m07-degsets-20261207:start -->
### PolynomialImageDegreeSetsDecidabilityLadder
Mapping degree sets of the form {0} ∪ ±Q(Z^n): recursive for n ≤ 2 using the announced effective Siegel bound (Alpöge and collaborator, Dec 2026), non-recursive for an explicit Q in 12 parameters (Sun), so 3 ≤ ν_deg ≤ 12. The sums-of-three-cubes set is itself a mapping degree set of 8-manifolds; three parameters in degree ≥ 4 with smooth leading form are recursive under the announced Lang–Vojta heights. Written proof, not independently audited. [Package](PolynomialImageDegreeSetsDecidabilityLadder/)
<!-- m07-degsets-20261207:end -->


<!-- x07ff-20261207:start -->
### FiniteFoldDefinitionsOfIntegersUnderAnnouncedAbc
Asks whether the announced abc gives a finite-fold Diophantine definition of Z in Q or quadratic fields (needed for the exact level of "infinitely many points"). Unconditionally, the witness variety of any finite-fold definition of an infinite set of S-integers has dense points but no curve with infinitely many points; under abc it has no general-type orbifold fibration. In the Kozachinskiy-Pasten-Vidaux definition abc forces the elliptic witness to be tP for almost all t, but four other sources of infinitely many witnesses remain; finite-fold definitions are equivalent to a finite-fold elliptic index graph. Question open. Written proof, not independently audited. [Package](FiniteFoldDefinitionsOfIntegersUnderAnnouncedAbc/)
<!-- x07ff-20261207:end -->


<!-- g05-pellnorms-20261207:start -->
### ProductPellGeneralNormsAndShiftedForms
Product x Pell beyond w = 1, c = 0: general Pell norms reduce orbitwise to the non-Lucas 2-adic Kummer criterion, and shifted forms pq = ar + bt + c with Delta = dc^2 + wN(g) a square become two-target divisibility problems (sufficiency conditional on the announced ERH). For non-square Delta every good prime divisor splits in Q(sqrt Delta), an unconditional obstruction; plus an explicit Hooley-type bound for the Artin-type prime with Frobenius condition under ERH. Written proof, not independently audited. [Package](ProductPellGeneralNormsAndShiftedForms/)
<!-- g05-pellnorms-20261207:end -->


<!-- x08-intpoly-20261207:start -->
### IntegerPolynomialRingsCurveFibresUnderAnnouncedAbc
Hilbert's tenth problem over Z[z] (and O_{K,S}[z]) for systems with curve fibres is decidable conditional on the announced abc alone (over Q: AbcInequalityRationals), whereas over Q[z] it is exactly as hard as Mordell-Weil ranks. Integrality of Pell powers and of line/torus components is decided unconditionally via Gauss valuations; genus-one coefficient curves need only Baker-Coates. Hence 2 <= mu(Z[z]) <= 11 conditionally. Written proof, not independently audited. [Package](IntegerPolynomialRingsCurveFibresUnderAnnouncedAbc/)
<!-- x08-intpoly-20261207:end -->


<!-- mordell-index-20261207:start -->
### EffectiveMordellAndTheManinProjectIndex
Index of thirteen packages applying the effective, sharp and uniform Mordell statements announced by Alpöge and coauthor (December 2026) to the Manin project: genus ≥ 2 strata decided with NP-type bounds, genus-1 and field-uniform two-unknown H10 reduced exactly to ranks, and special / log Calabi–Yau strata (H_3, product × Pell, type (2,2)) shown untouched. Written proof, not independently audited. [Package](EffectiveMordellAndTheManinProjectIndex/)
<!-- mordell-index-20261207:end -->


<!-- grh-manin-index-20261207:start -->
### RiemannHypothesesAndTheManinProjectIndex

This package indexes 12 packages that apply two GRH statements to the Manin / Hilbert-tenth project: the Lean-verified RH and Dirichlet GRH (Alpöge with Claude, Nov 2026), and the announced Dedekind ERH (Alpöge and coauthor, Dec 2026; statement only). Every GRH-type hypothesis found in the project needs only one of the two. HN ∈ AM and class-group NP ∩ coNP now rest on the announced ERH alone. The real-quadratic ternary H_3 case and the quartic mapping-torus degree set are settled unconditionally. Written proof, not independently audited. [Package](RiemannHypothesesAndTheManinProjectIndex/)
<!-- grh-manin-index-20261207:end -->


<!-- gtdimshift-20261207:start -->
### RationalPointsOnGeneralTypeVarietiesDimensionShift
Unconditional lift: rational points on k-folds reduce many-one to points on general-type (k+1)-folds (double covers of W x P^1), so existence on general-type varieties is as hard as H10. Conditional on the announced BombieriLangHeights Special clause: points on general-type (k+1)-folds are tt-equivalent to points on all k-folds (surfaces: genus-one existence, plus RANK for finiteness); geometric Lang locus explicit in dim <= 3, dim-4 gap narrowed to strict Calabi-Yau threefolds. Written proof, not independently audited. [Package](RationalPointsOnGeneralTypeVarietiesDimensionShift/)
<!-- gtdimshift-20261207:end -->


<!-- pts-lv-20261207:start -->
### EssentialFibresUnderLangVojta

Using the announced Lang–Vojta and Bombieri–Lang statements, every positive-dimensional component of the Zariski closure of the integral solutions of any Diophantine representation (fibrewise or on the total space) is not of log general type, is weakly special, and is never proper. Curve components are only A¹ or real-quadratic norm tori (Siegel). Because this holds for every Diophantine set, undecidable ones included, speciality of the essential fibre carries no complexity information; the closure of polynomial-height witnesses is always finite. Written proof, not independently audited. [Package](EssentialFibresUnderLangVojta/)
<!-- pts-lv-20261207:end -->


<!-- pts-uc-20261207:start -->
### UniformWitnessCountsOffTheLangLocus

From the announced uniform Bombieri–Lang statement: for a representation of degree d in m unknowns, at most ack 23 (max(m,d,1)+1) rational points of each fibre lie off its Lang locus, uniformly in x and with no dependence on Mordell–Weil ranks. So the witness count equals the count on the special part up to O(1). In two unknowns, witnesses on genus-≥2 components are boundedly many and have O(n) bits (announced effective Mordell for plane curves). The generic fibre over the x-line can be of general type and non-isotrivial while the witness pairs are Zariski dense. Written proof, not independently audited. [Package](UniformWitnessCountsOffTheLangLocus/)
<!-- pts-uc-20261207:end -->


<!-- v07redund-20261207:start -->
### AnnouncedVojtaAbcSzpiroRothRedundancies
Reverse direction for the announced Vojta statement and redundancies among the announced abc, Szpiro and Roth files. AbcInequalityFields follows from AbcInequalityRelative; Szpiro over Q and over number fields follows from the announced abc (exact slope match 6(1+e)/(1-5e) = 6+1/(m+1)), and Szpiro over fields even from Vojta alone; the Vojta tower constants specialised to P^1 give abc with a tower-5 constant and do not reproduce the announced abc or Roth constants. Written proof, not independently audited. [Package](AnnouncedVojtaAbcSzpiroRothRedundancies/)
<!-- v07redund-20261207:end -->


<!-- pts-cp-20261207:start -->
### CurveLikeDiophantineSetsAreInP

If the Zariski closure of all integer solutions of a Diophantine representation has dimension at most 1, the represented set is in P (non-uniformly, via Siegel's theorem: the curves are A¹ or real-quadratic norm tori). So every representation of an undecidable or EXP-complete set has an essential total space of dimension at least 2. Under the announced Lang–Vojta statement this space carries a weakly special, non-log-general-type component with dense integral points, and a two-unknown representation whose surface components are all of log general type defines a set in P. Written proof, not independently audited. [Package](CurveLikeDiophantineSetsAreInP/)
<!-- pts-cp-20261207:end -->


<!-- inv-essential-20261207:start -->
### EssentialFibresOfDiophantineRepresentations
Fixes candidate "essential fibres" of Diophantine representations (closure of integral points, split-factor quotient, Campana core, total space over the x-line) and decides their invariance under witness-preserving maps. Main no-go: the Cantor-paired Manders-Adleman set (NP-complete) has a representation with all integral fibres finite, so its essential fibres realize every class any essential fibre can realize, exactly as for N; the realizable family carries only the bit "finite-fold representation exists". The total space over the x-line cannot see the set at all (an NP-complete set and the empty set share it over Z[1/2]). Written proof, not independently audited. [Package](EssentialFibresOfDiophantineRepresentations/)
<!-- inv-essential-20261207:end -->


<!-- vojta-bombieri-lang-manin-index:start -->
### VojtaBombieriLangManinIndex
Index of eleven packages applying the Vojta / Bombieri–Lang statements announced by Alpöge and coauthor (Dec 2026, statements without proof) to the Manin / Hilbert's tenth problem project: integral points in many unknowns, generic hyperbolic equations, Lang exceptional sets, uniform counts and solution-count levels, the general-type band of product systems H_n, Campana points, bounded-degree points on curves, the dimension shift, and redundancies among the announced statements. Includes the dependency web, a consequences table, and the Masser (2002) consistency check. Written proofs, not independently audited. [Package](VojtaBombieriLangManinIndex/)
<!-- vojta-bombieri-lang-manin-index:end -->


<!-- inv-witnesspair-20261207:start -->
### WitnessPairClosuresOfDiophantineRepresentations
Studies the generic fibre over the x-line of the Zariski closure of polynomial-height witness pairs. For one representation it has no invariant geometry: N alone has equivalent representations whose generic witness fibre is a point or a genus-g curve of general type. The minimum dimension delta(S) over all representations is a real invariant: delta(S) = 0 exactly for finite unions of x-images of integral points on Siegel curves (genus 0, at most two points at infinity), which forces S into P; primes, composites, squarefree numbers and sums of two squares have delta >= 1. Written proof, not independently audited. [Package](WitnessPairClosuresOfDiophantineRepresentations/)
<!-- inv-witnesspair-20261207:end -->


<!-- zoo-rational-20261207:start -->
### RationalCurveFibresOneVersusTwoPointsAtInfinity
For fixed-shape Diophantine families whose fibres are rational curves, the integral-point problem is in NP ∩ coNP when the fibre is A^1 (one point at infinity), but can be NP-hard (Las Vegas reductions) when the fibre is G_m ("a divisor of a congruent to c mod b") or a compact conic (x² + 9^k y² = a, from the announced Extended Riemann Hypothesis). Bounded-height A^1 families are NP-complete (Manders–Adleman), and with two or more parameters the generic fibre type alone constrains nothing. Written proof, not independently audited. [Package](RationalCurveFibresOneVersusTwoPointsAtInfinity/)
<!-- zoo-rational-20261207:end -->


<!-- zoo-quadric-20261207:start -->
### QuadricFibresDefiniteVersusIndefinite
For fixed-shape Diophantine families with affine quadric fibres, the real place decides the complexity: definite families of rank ≥ 4 are NP-complete (Manders–Adleman with four squares or three triangular numbers), while indefinite diagonal families of rank ≥ 4 are in NP ∩ coNP by the Eichler–Kneser local–global principle, so one family can be both, on two regions with the same generic fibre. With a height bound every indefinite rank ≥ 3 is NP-complete; definite ranks 2–3 are NP-hard under Las Vegas reductions from the announced Extended Riemann Hypothesis; the package ends with a fibre-type → complexity table. Written proof, not independently audited. [Package](QuadricFibresDefiniteVersusIndefinite/)
<!-- zoo-quadric-20261207:end -->


<!-- cnt-parsimonious-20261207:start -->
### ParsimoniousDiophantineRepresentationsOfNP
Makes the polynomial-witness proof of NP = D parsimonious: for every nondeterministic polynomial-time machine there is a polynomial-height Diophantine representation over N whose witness count equals its number of accepting computations. Hence single-fold polynomial-height representations give exactly UP, few-fold give FewP, and witness counts give exactly #P (also ParityP, GapP, SPP). The global single-fold version would imply single-fold MRDP; integer unknowns stay open. Written proof, not independently audited. [Package](ParsimoniousDiophantineRepresentationsOfNP/)
<!-- cnt-parsimonious-20261207:end -->


<!-- cnt-genus2-20261207:start -->
### GenusTwoFibresBoundedAmbiguity
From the announced uniform Mordell count (rank-free) and the announced height bound for plane curves: a fixed-shape two-unknown Diophantine family whose fibres are irreducible curves of genus at least 2 has at most a constant number of points per fibre, all of linear bit length. So its set is in UP with constant ambiguity (hence FewP, SPP), and it cannot be NP-hard unless NP has constant ambiguity; genus 0 can be NP-complete (Manders-Adleman), genus 1 is open. Written proof, not independently audited. [Package](GenusTwoFibresBoundedAmbiguity/)
<!-- cnt-genus2-20261207:end -->


<!-- degbd-h10-polyrings-20261207:start -->
### DegreeBoundedHilbertTenthOverPolynomialRings
For every commutative ring A, Hilbert's tenth problem over A[z] with a unary witness-degree bound is polynomial-time equivalent to solvability of integer polynomial systems over A. Over C[z] this is Hilbert's Nullstellensatz problem (NP-hard, in the counting hierarchy, in AM from the announced extended Riemann hypothesis via Koiran), over R[z] it is ∃R-complete, over F_q[z] NP-complete; fixed shapes over C[z] and R[z] collapse to polynomial time, unlike over Z. Written proof, not independently audited. [Package](DegreeBoundedHilbertTenthOverPolynomialRings/)
<!-- degbd-h10-polyrings-20261207:end -->


<!-- witness-degree-cz-20261207:start -->
### WitnessDegreeGrowthOverComplexPolynomialRings
In generic fibre dimension 0 every continuous solution of a polynomial system over C[z] is polynomial of degree at most the Bezout number, so all function rings from C[z] to C(C,C) agree there. Pell-torus encodings carry integers in unary (least witness degree = least sup-norm of an integer zero; bounded-degree solvability NP-complete), bounded-degree complexity is blind to fibre dimension, and the decidability boundary is exactly where witness degree stops being computably bounded. Given Yu's NP = D, NP = D over C[z] with polynomial-degree witnesses is equivalent to an honest Diophantine definition of Z in C[z] (open; Denef's definition needs degree equal to the value). Written proof, not independently audited. [Package](WitnessDegreeGrowthOverComplexPolynomialRings/)
<!-- witness-degree-cz-20261207:end -->


<!-- logic-iso-20261207:start -->
### PolynomialIsomorphismOfDiophantineEncodingsOfNP

The polynomial-time analogue of the Myhill collapse for Diophantine problems. Every NP set is literally the positive value set of a fixed polynomial, so p-isomorphism of all NP-complete Diophantine value sets is exactly the Berman-Hartmanis conjecture; structured encodings (bounded systems, definite quadratics in 4 unknowns via unimodular padding) are p-isomorphic to SAT unconditionally, while unary fixed-shape encodings are NP-complete only if P = NP. Written proof, not independently audited. [Package](PolynomialIsomorphismOfDiophantineEncodingsOfNP/)
<!-- logic-iso-20261207:end -->


<!-- logic-thr-20261207:start -->
### FeasibleThresholdsOfDiophantineNPCompleteness

NP-level analogues of the surviving partitions of undecidable Diophantine problems. NP-completeness appears at 2 unknowns and degree 2 over N, at most 4 unknowns (definite quadratics) over Z, and at 4 products for product systems over Z, far below the undecidability thresholds; over C, R and finite fields every fixed shape is in P while over Z a degree-2 fixed shape is complete. The ladder and the lower degrees carry no Diophantine content at this level. Written proof, not independently audited. [Package](FeasibleThresholdsOfDiophantineNPCompleteness/)
<!-- logic-thr-20261207:end -->


<!-- arith-pell-20261207:start -->
### PellTypeConicFamiliesAreNPHard
The Pell-type conic family x^2 - b y^2 = a is NP-hard under Las Vegas reductions (from the announced Extended Riemann Hypothesis), closing the last open real type of conic families: the field Q(sqrt(9^k+2)) moves with the instance and its fundamental unit is 1 mod 3^k, so units no longer absorb the 3-adic congruence. Also: the split family (bv+2)w = a needs only two parameters (unconditional). For binary quadrics the real place decides nothing. Written proof, not independently audited. [Package](PellTypeConicFamiliesAreNPHard/)
<!-- arith-pell-20261207:end -->


<!-- bounded-size-entire-20261207:start -->
### BoundedSizeWitnessesForEntireFunctionHilbertTenth
Solvability by exponential polynomials with a unary bound on terms and degrees is polynomial-time equivalent to Hilbert's Nullstellensatz problem (a selector encoding of frequency coincidences), hence NP-hard and in AM from the announced extended Riemann hypothesis; the same holds for bounded-degree witnesses in C^ω, C^∞ and C(C,C) and in two variables, so the bounded rung of every function-ring ladder (decidable, open, Σ⁰₁- or Σ¹₁-complete) sits at the level of HN. Also an elementary classification of Pell solutions over exponential polynomials (undecidability itself is known). Written proof, not independently audited. [Package](BoundedSizeWitnessesForEntireFunctionHilbertTenth/)
<!-- bounded-size-entire-20261207:end -->


<!-- logic-pars-20261207:start -->
### ParsimoniousDiophantineNPInBoundedArithmetic

Re-derives the uniqueness gadgets of the parsimonious NP = D construction and removes its Gauss-Legendre monotonicity input: with Pade parameter U+5 the needed discrete monotonicity follows from the source error estimate. Witness maps are AC0 / polynomial-time (TC0 except one gcd certificate); S12 (conditionally VTC0) proves the bijection form of D1 = UP, and S12-provable complementarity of representations gives P. Written proof, not independently audited. [Package](ParsimoniousDiophantineNPInBoundedArithmetic/)
<!-- logic-pars-20261207:end -->


<!-- count-parabola-20261207:start -->
### PointCountsOfTwoUnknownQuadraticsAndTodasTheorem
Counting natural solutions of x^2 + by = c (the Manders-Adleman equation) is #P-complete under deterministic parsimonious reductions, so one query to this count decides the polynomial hierarchy (Toda). The least (unknowns, degree) of a #P-hard fixed shape is exactly (2, 2); counting divisors of mu below alpha (a two-places-at-infinity fibre) is #P-hard under Las Vegas reductions even with the factorisation given. Written proof, not independently audited. [Package](PointCountsOfTwoUnknownQuadraticsAndTodasTheorem/)
<!-- count-parabola-20261207:end -->


<!-- logic-tfnp-20261207:start -->
### TotalDiophantineSearchProblems

Every TFNP problem is equivalent, with a bijection of solutions, to finding a box zero of a fixed polynomial, so each standard TFNP class has a complete problem given by one polynomial. Translating witnesses between two Diophantine representations of the same set is exactly as hard as TFNP, already for the set of all inputs; natural total Diophantine problems are catalogued with their known classes, and the seed placing Pell in a TFNP class is killed (exponentially long least solutions). Written proof, not independently audited. [Package](TotalDiophantineSearchProblems/)
<!-- logic-tfnp-20261207:end -->


<!-- count-perm-20261207:start -->
### PermanentAsAParabolaPointCount
For a 0/1 matrix A, perm(A) is the number of integer points (x, y) with 0 <= x < 2^h of x^2 - b y = P(A), where b and h depend only on n and P is an explicit quadratic polynomial in the entries; every #P function on the Boolean cube factors the same way. On the cube the permanent is a fixed square-root-counting functional composed with a degree-2 map. Written proof, not independently audited. [Package](PermanentAsAParabolaPointCount/)
<!-- count-perm-20261207:end -->


<!-- arith-ternary-20261207:start -->
### IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy
Fixed-shape indefinite ternary quadric families Q_a(y) = n(a) are in NP ∩ coNP ∩ ZPP^FACT (modulo the cited local spinor-norm tables of Schulze-Pillot), via an explicit form of Kneser's spinor-exception criterion that also decides which half of the spinor genera represents n; rank ≥ 4 non-diagonal indefinite families are in NP ∩ coNP. With earlier results: for rank ≥ 3 the real place decides (indefinite easy, definite NP-hard), for rank 2 it decides nothing. Written proof, not independently audited. [Package](IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy/)
<!-- arith-ternary-20261207:end -->


<!-- count-axkatz-20261207:start -->
### FirstDigitBeyondAxKatzIsParityPComplete
Over F_2, Ax-Katz forces 2^{ceil(n/d)-1} to divide the number of zeros of a degree-d polynomial; for d | n the first free digit equals the parity of perfect matchings of the hypergraph of top-degree monomials. Hence it is a Pfaffian (polynomial time) for quadratics and ParityP-complete for cubics, via parsimonious reductions to 3-dimensional matching. Written proof, not independently audited. [Package](FirstDigitBeyondAxKatzIsParityPComplete/)
<!-- count-axkatz-20261207:end -->


<!-- count-birch-20261207:start -->
### SharpPHardBoxCountsInsideTheCircleMethodRange
Counting integer zeros of the nonsingular five-variable quadratic form x^2 + uz - vt in boxes is #P-complete, although the form lies inside Birch range; the split form xy - zw gives #P-hardness under Las Vegas reductions. Circle-method smoothness concerns dilates of one fixed box, while the hard inputs vary box shape, so the guess that smooth asymptotics forbid #P-hardness is refuted for box counts. Written proof, not independently audited. [Package](SharpPHardBoxCountsInsideTheCircleMethodRange/)
<!-- count-birch-20261207:end -->


<!-- arith-onepar-20261207:start -->
### NPHardnessWithOneParameterOrOneProduct
One parameter is never a restriction: injective polynomial decoding gives explicit integer-valued polynomials whose value sets are NP-complete (6 variables, deterministic) or NP-hard under Las Vegas reductions (3 variables, degree 12), while univariate value sets are in P; the only open dimension is 2. For product systems, H_0 is in P and already H_1 (one product constraint) is NP-complete under Las Vegas reductions, bounded H_1 NP-complete, H_4 NP-hard deterministically. Written proof, not independently audited. [Package](NPHardnessWithOneParameterOrOneProduct/)
<!-- arith-onepar-20261207:end -->


<!-- arith-genus1-20261207:start -->
### GenusOneFibresHaveShortIntegralPoints
From the announced effective Mordell theorem (heights linear in coefficient height and log discriminant), every integral point of y^2 = f(x), f cubic or quartic with nonzero discriminant, has O(input) bits: lift to the genus-3 cover w^2 = xi_1 + xi_2 of the 2-covering, whose field is unramified outside 2 disc(f). Hence fixed-shape genus-one Weierstrass families are in NP; NP-hardness and coNP membership stay open. Written proof, not independently audited. [Package](GenusOneFibresHaveShortIntegralPoints/)
<!-- arith-genus1-20261207:end -->


<!-- cp2deg-20261207:start -->
### MapsToTheComplexProjectivePlaneAndIntersectionFormComplexity

Degrees of maps from a closed 4-manifold to CP² are the values of its intersection form, so "is there a map of degree n" is a representation problem. Complexity table: indefinite forms are in P, smooth closed definite forms are in P except rank 2 (Donaldson), topological definite forms are in NP with every fixed rank in P (NP-hardness open), and smoothability of definite simply connected 4-manifolds is in NP ∩ coNP. Bounded definite 2-handlebodies, and closed smooth manifolds such as #kCP² with one prescribed area functional, give NP-complete and #P-complete problems. Written proof, not independently audited. [Package](MapsToTheComplexProjectivePlaneAndIntersectionFormComplexity/)
<!-- cp2deg-20261207:end -->


<!-- s2ext-20261207:start -->
### ExtensionIntoTheTwoSphereWithOneTopCellIsNPHard

Extending a map into S² over a 4-dimensional simplicial pair with one relative top cell is decidable (one quadratic equation) but NP-hard, already with top relative cohomology Z. The proof is a polynomial-size simplicial realisation of any unary-coefficient quadratic; counting the realised pullback classes is #P-hard, and the CP² analogue is NP-hard too. Dimension ≤ 3 is in P; NP membership of the one-top-cell case is open and would follow from single quadratic Diophantine equations being in NP. Written proof, not independently audited. [Package](ExtensionIntoTheTwoSphereWithOneTopCellIsNPHard/)
<!-- s2ext-20261207:end -->


<!-- fun-ptime-rungs-20261207:start -->
### PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth
Hilbert's tenth problem over entire functions of two variables (language z, e^{2πiz}) with polynomial-time computable witnesses is Σ⁰₂-complete, exactly like exponential type, and the same holds for every enumerable class of total algorithms above polynomial time; all exponential polynomials give Σ⁰₁. Bounding the description length of the witness program drops the level to Π⁰₁ (polynomial time) and Π⁰₂ (computable). Written proof, not independently audited. [Package](PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth/)
<!-- fun-ptime-rungs-20261207:end -->


<!-- cp3cubes-20261207:start -->
### MapsToComplexProjectiveSpaceSumsOfPowersAndCubicForms

Homotopy classes of maps from a closed 2n-manifold to CP^n are H², with degree x^n. So D(#kCP^n, CP^n) is the set of sums of k n-th powers, and D(#3CP³, CP³) is exactly the set of sums of three cubes, whose decidability is open. Using Wall's classification, every integral cubic form (times 12) is the CP³-degree form of a closed smooth simply connected spin 6-manifold. Hence "is there a map to CP³ of degree 12" is NP-hard on closed 6-manifolds and the count of homotopy classes is #P-hard, while the analogous closed 4-manifold question is still open. Written proof, not independently audited. [Package](MapsToComplexProjectiveSpaceSumsOfPowersAndCubicForms/)
<!-- cp3cubes-20261207:end -->


<!-- fld-h2np-20261207:start -->
### TwoProductSystemsAreInNP
Integer solvability of a linear system plus two product constraints (H_2) is in NP, although it contains Pell equations with exponentially long least solutions: Pell-type binary quadratics are the only source of long minimal solutions, and they are handled by Lagarias's succinct certificates. Hence H_2 is NP-complete under Las Vegas reductions, and full three-product systems are in NP. Written proof, not independently audited. [Package](TwoProductSystemsAreInNP/)
<!-- fld-h2np-20261207:end -->


<!-- fun-counting-20261207:start -->
### CountingBoundedDegreeSolutionsOverPolynomialRings
The reduction of degree-bounded Hilbert's tenth problem over A[z] to systems over A is a bijection of solution sets, so counting solutions of degree ≤ D over F_q[z] is parsimoniously #P-complete, and over C[z] counting connected components of the solution space is FPSPACE-complete (dimension in AM from announced ERH). Katz's theorem on the coefficient system gives a q-adic divisibility of the count growing linearly in D with slope (m − Σd_i²)/d, a quantitative Tsen–Lang statement. Written proof, not independently audited. [Package](CountingBoundedDegreeSolutionsOverPolynomialRings/)
<!-- fun-counting-20261207:end -->


<!-- bil-feasible-20261207:start -->
### FeasibleManinBilinearSystems
For every fixed nonzero bilinear map B over the integers, Manin's bilinear systems with all coordinates in a constant box [−N_B, N_B] are NP-complete under deterministic reductions, and box solution counts equal a polynomial-time computable factor times #SAT. A parsimonious reduction is impossible on symmetric boxes unless NP ⊆ RP (sign involution), but for B = d·uv the box [0, 1] gives exact parsimony and all integer solutions number exactly 2·#SAT. Written proof, not independently audited. [Package](FeasibleManinBilinearSystems/)
<!-- bil-feasible-20261207:end -->


<!-- fld-quadok-20261207:start -->
### QuadricRepresentationOverNumberRingsRealPlacesDecide
Over the ring of integers of a fixed number field, diagonal quadric families of rank at least 4 are in NP ∩ coNP as soon as the form is isotropic at one archimedean place (so always when the field has a complex place), while for totally real fields with infinitely many inert primes some totally definite family of every rank at least 4 is NP-complete under deterministic reductions. Example: x² + b(z₁² + ⋯ + z₄²) = A is NP-complete over Z and Z[√2] and in NP ∩ coNP over Z[i]. Written proof, not independently audited. [Package](QuadricRepresentationOverNumberRingsRealPlacesDecide/)
<!-- fld-quadok-20261207:end -->


<!-- bil-piso-20261207:start -->
### PolynomialIsomorphismOfManinBilinearProblems
For every fixed nonzero bilinear map B over the integers, Manin's problem is p-isomorphic to the halting set (so all of them, and Hilbert's tenth problem, are pairwise p-isomorphic), via free padding rows k·B(u,v) − k·B(u,v) = 0 and the Berman–Hartmanis theorem; the bounded version is p-isomorphic (first-order isomorphic, given Agrawal) to SAT. The least witness size of solvable B-systems eventually exceeds every computable function; the extension-problem analogue is stated conditionally. Written proof, not independently audited. [Package](PolynomialIsomorphismOfManinBilinearProblems/)
<!-- bil-piso-20261207:end -->


<!-- fun-honest-20261207:start -->
### HonestDefinitionsOfTheIntegersNeedExponentiallyManyComponents
Whether Z is honestly Diophantine over C[z] (witness degree polylogarithmic in the integer) stays open, but an honest definition would need degree-D witness spaces with exp(D^ε) connected components. Definitions built from r Pell tori (Denef's and its variants) have O(D^r) components and therefore need witness degree at least |a|^{1/r} on half of [−M, M], and this exponent is attained for every r. Infinite sets of integers need positive fibre dimension, and an honest definition of the 0/1-coefficient polynomials would suffice. Written proof, not independently audited. [Package](HonestDefinitionsOfTheIntegersNeedExponentiallyManyComponents/)
<!-- fun-honest-20261207:end -->


<!-- fld-twounk-20261207:start -->
### TwoUnknownEquationsWitnessSizeByGenus
Shortest solutions of two-unknown equations against input length: for infinitely many primes p the conic x² − 2(pz + r)² = 1 is solvable with every solution exponentially long (unconditional), so genus 0 defeats any polynomial witness law. From the announced MordellPlaneCurves statement, curves all of whose rational components have genus at least 2 have rational points of polynomial height under dense encoding, putting that stratum in NP; a sparse genus-(N−1) example shows density is necessary. Written proof, not independently audited. [Package](TwoUnknownEquationsWitnessSizeByGenus/)
<!-- fld-twounk-20261207:end -->


<!-- fun-continuous-20261207:start -->
### ComplexityOfContinuousSolutionsInOneComplexVariable
Hilbert's tenth problem over continuous functions of one complex variable, known to be decidable, is in 2-EXPTIME: the decision procedure is a bounded number of doubly exponential stratification and cylindrical-decomposition steps. Two-point connectivity of complex varieties (NP-hard) reduces to it, so it is PSPACE-hard if that problem is; smooth and real-analytic versions are HN-hard with no upper bound yet. Written proof, not independently audited. [Package](ComplexityOfContinuousSolutionsInOneComplexVariable/)
<!-- fun-continuous-20261207:end -->


<!-- bil-fields-20261207:start -->
### ManinBilinearProblemOverFieldsAndFunctionRings
Manin's coefficient-only bilinear problem over other rings: for every nonzero B and every nonzero complex algebra (C[z], entire functions, C^∞, C(C,C), meromorphic functions) the solvable systems are exactly those solvable over C, and the problem is equivalent to Hilbert's Nullstellensatz problem (NP-hard, PSPACE, in AM from the announced ERH); adding the coefficient z makes C[z] undecidable. Over the reals the class is ∃R when the adjoint centre has a real place and HN for imaginary quadratic multiplication; over finite fields counts are |Aut|·q^ρ·#SAT with a mod (q−1) no-go for parsimony. Written proof, not independently audited. [Package](ManinBilinearProblemOverFieldsAndFunctionRings/)
<!-- bil-fields-20261207:end -->


<!-- bil-blintable-20261207:start -->
### FewLeftUnknownsFeasibilityTable
Decidability against feasibility for integer bilinear systems with r left unknowns (BLIN_r) and product systems H_n: H_n reduces to BLIN_{n+1} (2-to-1 on solutions), BLIN_2 is not in coNP unless NP = coNP, and membership of BLIN_2 in NP is settled on six of the eight branches of its decision procedure (one from the announced EffectiveMordell), leaving cubic Thue curves and Pell orbits in residue classes. With a box, NP- and #P-completeness already start at BLIN_1 and H_0. Written proof, not independently audited. [Package](FewLeftUnknownsFeasibilityTable/)
<!-- bil-blintable-20261207:end -->


<!-- q-mahlerwaring-20261207:start -->
### EffectiveMahlerFractionalPartsAndIdealWaring

Makes Mahler's ineffective bound for the fractional parts of (p/q)^N explicit from two announced statements: from the announced abc inequality, ||(p/q)^N|| >= p^(-N/(n+1)) / (1.5 rad(pq) tower(3,12n+90)) for every N, with no threshold; independently, from the announced subspace statement applied in dimension two over Q. Consequence: the ideal Waring formula g(k) = 2^k + floor((3/2)^k) - 2 holds for every k outside the explicit window 471600000 < k < 2^(2^126+6), so the ideal Waring theorem reduces to an explicitly bounded (infeasible) finite check. Written proof, not independently audited. [Package](EffectiveMahlerFractionalPartsAndIdealWaring/)
<!-- q-mahlerwaring-20261207:end -->


<!-- q-ldsmodel-20261207:start -->
### LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity

Instantiates the positivity and Skolem oracles of the linear-dynamical-systems literature by the announced Lean statements, after an exact fidelity check. Consequences: semialgebraic MSO model checking for every real-algebraic diagonalisable linear dynamical system is decidable (via Karimov-Kelmendi-Nieuwveld-Ouaknine-Worrell), and algebraic MSO model checking is decidable for all linear dynamical systems, diagonalisable or not, since the announced Skolem statement covers all integer recurrences. The boundary (non-diagonalisable systems with semialgebraic predicates) is located and shown consistent with the Ouaknine-Worrell hardness; the seed MSO(N,<,2^N,3^N,5^N) without Schanuel is killed. Written proof, not independently audited. [Package](LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity/)
<!-- q-ldsmodel-20261207:end -->


<!-- q-cubicpowers-20261207:start -->
### PerfectPowersInCubicRecurrencesUnderAnnouncedSubspace

Writes out the effective form of the Corvaja-Zannier argument against the announced effective subspace statement: for an integer recurrence with simple roots and a positive dominant root, the q-th powers are computable for each q (a finite set plus explicit identity families), and with the effective Shorey-Stewart/Petho bound on q all perfect powers are computable. For third-order recurrences with irreducible characteristic polynomial (Petho's finiteness theorem, previously ineffective) the perfect powers become finite and computable; in particular Petho's question on squares among the Tribonacci numbers reduces to an explicitly bounded finite computation. Written proof, not independently audited. [Package](PerfectPowersInCubicRecurrencesUnderAnnouncedSubspace/)
<!-- q-cubicpowers-20261207:end -->


<!-- p-cyclic-20261207:start -->
### CyclicReductionDensitiesUniformLowerBound

From the announced ERH and uniform Serre open-image statements: every non-CM E/Q with Q(E[2]) != Q has cyclic reduction at a set of primes of density at least 2^(-163), one absolute constant; over number fields of degree <= d the density is 0 or >= c(d). Unconditional group-theoretic core: delta_E >= 0.24/log L where L is the largest non-surjective prime; entanglement lemma above the threshold. Written proof, not independently audited. [Package](CyclicReductionDensitiesUniformLowerBound/)
<!-- p-cyclic-20261207:end -->


<!-- s-sumprod-20261207:start -->
### SumProductExpandersInBoundedDegreeNumberFields
The announced asymmetric three-set Erdős–Szemerédi statement (Alpöge and coauthor, Dec 2026, statement without proof) gives, over every number field of bounded degree, the expanders |A + AA|, |A(A+A)|, |A(A−A)|, |(A±A)(A±A)|, |A + A/A| ≥ |A|^(2−2ε) and a universal-expansion dichotomy. Unconditionally, the 2026 counterexamples over R force any valid threshold to grow at least exponentially in the degree, so the announcement is consistent with them; the failure degree lies between log^(9)|A| and log|A|. Written proof, not independently audited. [Package](SumProductExpandersInBoundedDegreeNumberFields/)
<!-- s-sumprod-20261207:end -->


<!-- r-uniformao-20261207:start -->
### UniformAndreOortCountsInModularProductsAndSchottkyLocus
Specialising the announced effective Zilber-Pink statement for pure Shimura data (Alpöge and coauthor, Dec 2026, statement without proof) to Y(1)^n and A_4: every variety in C^n of degree at most e in each variable has at most ack(22, 6(e+1)+max(3n,n!)+1) CM points off positive-dimensional special subvarieties, uniformly in coefficients and field of definition; the same bound counts unlikely intersections on curves (uniform Habegger-Pila). On the genus-4 Schottky locus all but ack(22,45) CM points lie on special subvarieties inside it. Written proof, not independently audited. [Package](UniformAndreOortCountsInModularProductsAndSchottkyLocus/)
<!-- r-uniformao-20261207:end -->


<!-- p-brumer-20261207:start -->
### EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds

From the announced l-torsion bounds for class groups: the Brumer-Silverman conjecture (at most C_eps q^eps elliptic curves over Q of conductor q, also over number fields), integral points on y^2=x^3+Ax+B at most C_eps |Delta|^eps, and, combined with the announced Szpiro inequality, rank E(Q) <= 3 omega(6N) + eta log N + C(eta), i.e. rank = o(log N) without any hypothesis on L(E,s) (corrected; an earlier summary overstated this as log N/log log N). The implications are known; the status change and the explicit Szpiro combination are new. Written proof, not independently audited. [Package](EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds/)
<!-- p-brumer-20261207:end -->


<!-- r-isogprimes-20261207:start -->
### UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity
From the announced Serre-uniformity statement (Alpöge and coauthor, Dec 2026, statement without proof), whose LargeImageAbove clause gives SL_2 in the mod-p image for p > c[F:Q]^4 uniformly over number fields: non-CM isogeny primes over degree-d fields are at most c d^4 (unconditionally at least (12-o(1))d), X_0^+(p)(Q) has only cusp and CM points for p > 16c (large-p Galbraith problem), isogeny points have Galois orbits of size at least (P(N)/c)^{1/4} uniformly in the height, and exceptional sets are computable modulo finitely many genus-one modular curves. Written proof, not independently audited. [Package](UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity/)
<!-- r-isogprimes-20261207:end -->


<!-- r-isogprimes-fix-20261207:start -->
### UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity (typo fix)
Typo fix. Written proof, not independently audited. [Package](UniformIsogenyPrimesAndGalbraithProblemUnderAnnouncedSerreUniformity/)
<!-- r-isogprimes-fix-20261207:end -->


<!-- q-convergents-20261207:start -->
### EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers

Answers two questions of Bugeaud and Nguyen on the convergents p_k/q_k of a real algebraic number with effective rates, conditional on announced statements: from the announced effective Ridout theorem, [p_k q_k]_S < q_k^(1/(t+1)) beyond an explicit threshold, hence P(q_k) >> log q_k with an explicit constant (unconditionally only log log q_k-type bounds for P(p_k q_k) are known); from the announced effective subspace theorem, the number of nonzero base-b digits and of digit changes of q_k and p_k tends to infinity effectively, which Bugeaud and Nguyen called very difficult. Written proof, not independently audited. [Package](EffectivePrimeFactorsAndDigitsOfConvergentsToAlgebraicNumbers/)
<!-- q-convergents-20261207:end -->


<!-- s-sectors-20261207:start -->
### PolynomialPackingFunctionsOnPlanarLatticeSectors
Unconditionally, no quadratic polynomial packs the lattice points of the plane, of any half-plane through 0, or of a non-convex sector with algebraic boundary slopes; on convex sectors a degenerate quadratic part forces rational rays, so sectors with algebraic irrational rays carry no quadratic packing polynomial (Brandt–Gjaldbæk Question 4 for algebraic rays). With the announced Sectors and Fueter–Pólya statements (Alpöge and coauthor, Dec 2026, without proof) this classifies packing polynomials of every degree on all planar sectors except those with a transcendental boundary slope. Written proof, not independently audited. [Package](PolynomialPackingFunctionsOnPlanarLatticeSectors/)
<!-- s-sectors-20261207:end -->


<!-- r-arakelov-20261207:start -->
### ArakelovSlopesOfAnnouncedHeightAndParshinInequalities
The announced sharp height conjecture and Parshin-type arithmetic BMY inequalities (Alpöge and coauthor, Dec 2026, statements without proof) have slopes g/2, 2g-2 and 4g+2. The SlopeSharp clause is proved unconditionally with powers of Frey curves. The three slopes satisfy Noether's identity and transcribe function-field theorems (Arakelov, slope inequality). The only gap between the two statements for Jacobians is the archimedean delta invariant. The height statement gives isogeny degrees polylogarithmic in the conductor. Written proof, not independently audited. [Package](ArakelovSlopesOfAnnouncedHeightAndParshinInequalities/)
<!-- r-arakelov-20261207:end -->


<!-- p-brauer-20261207:start -->
### BrauerCompositumProblemAndAnnouncedAnalyticStatements

The Compositum clause of the announced Dedekind statement is Brauer's problem (zeta(KM)zeta(K cap M)/(zeta(K)zeta(M)) entire). A one-line lemma (multiplicity dim V^J - dim(V^H1 + V^H2) >= 0) shows it follows from Artin's conjecture, so the announced Dedekind statement is redundant given announced Artin holomorphy, and proves Brauer's problem unconditionally whenever the Galois closure group is an M-group (e.g. supersolvable). Given the announced ERH, Artin, Dedekind and Brauer reduce to holomorphy on the critical line (Heilbronn characters); coverage audit of classical GRH-conditional theorems. Written proof, not independently audited. [Package](BrauerCompositumProblemAndAnnouncedAnalyticStatements/)
<!-- p-brauer-20261207:end -->


<!-- mq-dictionary-20261207:start -->
### BoundedBilinearSystemsAsStructuredQuadraticSystems
A B-system is the bilinear system with Kronecker coefficient tensor a⊗B: an oil-and-vinegar system with public oil spaces, literally the Kipnis-Shamir MinRank modelling for scalar B, and its equivalence problem is matrix code equivalence (B plays no role; the centre is shared by all B-systems). Over F_q, one-sided underdetermination (rho·r >= s·p' + k) and overdetermination (rank r^2) are solved by linear algebra; the middle window is left as a conjecture with attack costs. Written proof, not independently audited. [Package](BoundedBilinearSystemsAsStructuredQuadraticSystems/)
<!-- mq-dictionary-20261207:end -->


<!-- mq-collisions-20261207:start -->
### CompressingBilinearMapsAreNeverCollisionResistant
Every compressing bilinear map over a field (dim Z < dim X + dim Y) has collisions with arbitrary prescribed distinct first components, found by one homogeneous linear solve; no genericity needed, so no compressing B-system map f_a is collision resistant over F_q. On the integer box, (U,V) and (-U,-V) always collide, and collisions with chosen first components are exactly 2N-short kernel vectors of a structured integer matrix, so collision resistance there is a structured SIS question, left open. Written proof, not independently audited. [Package](CompressingBilinearMapsAreNeverCollisionResistant/)
<!-- mq-collisions-20261207:end -->


<!-- r-shafhyp-20261207:start -->
### ShapeOfTheAnnouncedShafarevichBoundsForHypersurfaces
Tests the shape of the announced effective Shafarevich bounds for smooth hypersurfaces (Alpöge and coauthor, Dec 2026, statement without proof). Binary quartics built from S-unit triples show that the announced coefficient-height bound, linear in log N_S, cannot be improved. The announced count is consistent with Erdős-Stewart-Tijdeman. Over Q with everywhere good reduction in dimension at most 3, only the binary cubic xy(x+y) occurs (known ingredients). Written proof, not independently audited. [Package](ShapeOfTheAnnouncedShafarevichBoundsForHypersurfaces/)
<!-- r-shafhyp-20261207:end -->


<!-- p-cycprog-20261207:start -->
### CyclicReductionInArithmeticProgressionsUniformDichotomy

From the announced ERH and uniform Serre open-image statements: for fixed n, every non-CM E/Q and every a coprime to n, either essentially all primes p = a mod n have non-cyclic reduction (exceptions only among p dividing M N_E), or the cyclic ones have density at least an explicit c(n) independent of E and a; same over number fields of bounded degree. Unconditional core: entanglement lemma at prime-power levels. Written proof, not independently audited. [Package](CyclicReductionInArithmeticProgressionsUniformDichotomy/)
<!-- p-cycprog-20261207:end -->


<!-- s-injective-20261207:start -->
### InjectiveDiagonalBinaryFormsOverNumberFields
Conditionally on the announced four-term height bound (Alpöge and coauthor, Dec 2026, statement without proof), for every number field F and every c outside an explicit finite set E_F (over Q, E_Q = {±1, ±2, ±1/2}) the form x^n + c·y^n is injective on F² for all large n coprime to the number of roots of unity of F, with explicit thresholds; unconditionally these conditions are necessary (x^n + 2y^n takes the value 1 at (1,0) and (−1,1)). This gives explicit polynomial injections F^k → F over every number field and recovers the announced x^n + 3y^n statement qualitatively. Written proof, not independently audited. [Package](InjectiveDiagonalBinaryFormsOverNumberFields/)
<!-- s-injective-20261207:end -->


<!-- mq-owf-20261207:start -->
### PlantedBilinearSystemsOneWaynessAndAttacks
Quadratic systems reduce exactly to scalar bilinear systems (r = n+1, s = s'+n+1), so the planted bilinear map is one-way on the induced structured distribution under the MQ assumption. For fixed B and box, the Gram tensor B(u_i,v_j) determines a solution in polynomial time, giving worst-case polynomial time at coefficient rank r^2 and a low-density lattice attack when coefficients have about r^4/(2s) bits; small coefficients with r <= s <= r^(2-gamma) remain a conjecture. Written proof, not independently audited. [Package](PlantedBilinearSystemsOneWaynessAndAttacks/)
<!-- mq-owf-20261207:end -->


<!-- distnp-20261207:start -->
### DistributionalCompletenessOfBoundedBilinearSystems
For every fixed nonzero bilinear map B, the bounded B-system problem with a constant box is DistNP-complete (deterministic Levin reductions) under an explicit P-computable distribution: a fixed bilinear template with random coefficient bits; under UP not in DTIME(2^{O(n/log n)}) it is not in AvgP (via Hirahara 2021). Conversely, by Gurevich's flatness theorem, no uniform distribution on systems of a given shape is complete under deterministic reductions unless DEXP = NEXP. Written proof, not independently audited. [Package](DistributionalCompletenessOfBoundedBilinearSystems/)
<!-- distnp-20261207:end -->


<!-- sis-hash-20261207:start -->
### SISHashesFromFixedBilinearMaps
For a fixed bilinear map B, a bounded bilinear system with frame right unknowns computes the hash u ↦ (Σ_i B(u_i, w_qi))_q mod q. The hash matrix is exactly uniform (Ajtai's SIS in dimension ps) iff the flattening of B along the right factor is onto mod q; trace forms qualify. For every B with zero left radical, breaking the hash yields an SIS solver in dimension s, which is tight for Z[x]/(x^d−1). The seed regime with s ≥ r_L r_R is shown to be degenerate. Written proof, not independently audited. [Package](SISHashesFromFixedBilinearMaps/)
<!-- sis-hash-20261207:end -->


<!-- thresh-20261207:start -->
### RandomBoundedBilinearSystemsSharpThreshold
Random bounded bilinear systems modulo a prime Q: the expected number of box solutions is exactly T Q^{-ps}, and for anisotropic B (e.g. a nondegenerate form, or multiplication in a number field order with Q inert) a second-moment argument gives a sharp satisfiability threshold at s* = r(m+n) log(sigma)/(p log Q) with a constant-width window. Linearisation solves random systems with about r^2 rows in errorless average polynomial time, and below the threshold the uniform and planted distributions are statistically close; refutation between s* and r^2 is left open. Written proof, not independently audited. [Package](RandomBoundedBilinearSystemsSharpThreshold/)
<!-- thresh-20261207:end -->


<!-- mq-trapdoor-20261207:start -->
### HidingRingCircuitsInBilinearSystemsGivesNoTrapdoor
Masking a centre-compiled ring circuit inside a B-system can only use matrix code equivalence (the left/right bipartition is public, so there is no hidden oil space), and every compiled row has rank at most 2, with low-rank flattenings at non-frame unknowns, unlike random matrix codes. A Goubin-Courtois kernel search then removes the mask in q^{O(1)} time under the standard MinRank genericity heuristic, so the compiler gives no UOV-like trapdoor in that regime. Written proof, not independently audited. [Package](HidingRingCircuitsInBilinearSystemsGivesNoTrapdoor/)
<!-- mq-trapdoor-20261207:end -->


<!-- sis-module-20261207:start -->
### ModuleSISFromMultiplicationAndTraceMaps
The module structure carried by a bilinear SIS hash is the left centroid of B, which lies in the centre of the adjoint ring but can be much smaller. Trace forms of orders have a large centre yet give unstructured Ajtai SIS. Multiplication maps of orders give module-SIS (known worst-case reductions of Lyubashevsky–Micciancio, Peikert–Rosen, Langlois–Stehlé), and reducible defining polynomials collapse the dimension. Non-maximal orders and matrix algebras reduce to the maximal or scalar case. Written proof, not independently audited. [Package](ModuleSISFromMultiplicationAndTraceMaps/)
<!-- sis-module-20261207:end -->


<!-- planted-20261207:start -->
### PlantedBilinearMapOneWayness
The planted bounded bilinear map (a, x) -> (a, sum a_ij B(u_i, v_j) mod Q) is inverted in polynomial time by linearisation for s >= r^2 + t rows and by a rigorous kernel attack for s >= r^2 - O(r). For a nondegenerate bilinear form and binary inputs, an inverter yields an inverter for the uniform binary knapsack, hence (Micciancio-Mol, Micciancio-Peikert 2013) the map is one-way just above its satisfiability threshold, assuming worst-case hardness of approximating lattice problems to polynomial factors. Written proof, not independently audited. [Package](PlantedBilinearMapOneWayness/)
<!-- planted-20261207:end -->


<!-- s-intinj-20261207:start -->
### QuadraticInjectionsOfLatticeSectorsIntoTheIntegers
Unconditionally, every integer-valued injective quadratic polynomial on the lattice points of a planar sector (plane, half-plane, convex or non-convex) is bounded on one side, so no quadratic polynomial maps Z², Z × N₀, N₀² or any sector bijectively onto Z; the proof combines a harmonic overcount along rational null directions with a one-sided Diophantine band along irrational ones. With the announced Fueter–Pólya statements (Alpöge and coauthor, Dec 2026, without proof) the whole-plane cases are settled in every degree; proper sectors onto Z in degree ≥ 3 remain open. Written proof, not independently audited. [Package](QuadraticInjectionsOfLatticeSectorsIntoTheIntegers/)
<!-- s-intinj-20261207:end -->


<!-- sis-rankone-20261207:start -->
### RankOneSISAndBilinearSystemsWithBothSidesShort
With both sides of a bounded bilinear system secret and short and the coefficients uniform mod q, the problem is SIS restricted to rank-one tables. It is at least as hard as SIS with s rows and r_L r_R columns, and at most as hard as SIS with r_R columns. The planted map is one-way in the compressing regime (an inverter yields an SIS solver). It is inverted in polynomial time by linearisation plus fixed-dimension integer programming once s ≥ r_L r_R. The window between these regimes is stated as a conjecture, with the known attacks. Written proof, not independently audited. [Package](RankOneSISAndBilinearSystemsWithBothSidesShort/)
<!-- sis-rankone-20261207:end -->


<!-- barriers-20261207:start -->
### WorstToAverageBarriersForBoundedBilinearSystems
Applies Feigenbaum-Fortnow, Bogdanov-Trevisan, AGGM and Hirahara exactly to bounded bilinear systems. Every gap version, up to "no integer solution at all", stays NP-hard, so no non-adaptive worst-case-to-average-case reduction from any gap exists unless coNP is in NP/poly, and the lattice escape by enlarging the gap is unavailable. What remains is an Ajtai-type route from worst-case lattice problems in NP and coNP to the planted bilinear map via a knapsack embedding, plus non-black-box implications from Hirahara for the Levin-complete distribution. Written proof, not independently audited. [Package](WorstToAverageBarriersForBoundedBilinearSystems/)
<!-- barriers-20261207:end -->


<!-- sis-intmod-20261207:start -->
### IntegerBoxVersusModularBilinearSystems
For every nonzero bilinear map B, bounded B-systems over Z and mod q are polynomial-time equivalent. Small coefficients make the two coincide once q exceeds the row values. Large coefficients are absorbed by slack pairs with coefficient q, provided q does not divide the index of the image lattice of B. A frame gadget, which needs no frame lemma, then gives explicit samplable distributions of bounded B-systems on which finding a solution yields an SIS solver, or recovers an LWE secret. The bounded mod-q problem is NP-complete for every q above a constant, and the lattice-hard layer is separated from the NP-hard one by the Bogdanov–Trevisan barrier. Written proof, not independently audited. [Package](IntegerBoxVersusModularBilinearSystems/)
<!-- sis-intmod-20261207:end -->


<!-- r6-recombination-index-20261207:start -->
### AnnouncedArithmeticStatementsRecombinationIndex

Index of 16 packages combining the announced ERH, Artin, Dedekind, class-group, Skolem, subspace, Ridout, Serre-uniformity, Zilber–Pink, height, BMY, Shafarevich, Erdős–Szemerédi, Fueter–Pólya and four-term statements with each other and with classical results. Highlights: X_0^+(p)(Q) trivial for all large p (Galbraith), a uniform 2^-163 lower bound for cyclic-reduction densities, effective Mahler bounds for (p/q)^N, sum-product expanders of exponent 2 in bounded-degree number fields, and a redundancy (announced Artin implies announced Dedekind). Written proof, not independently audited. [Package](AnnouncedArithmeticStatementsRecombinationIndex/)
<!-- r6-recombination-index-20261207:end -->


<!-- torus-kernel-20261207:start -->
### TorusKernelTensorDeterminants
Removes the O(log N) bound on the pointwise-fixing algebra in the geometric rank-frame reduction from special-linear to ordinary tensor isomorphism over fixed finite fields: arbitrarily many small simple factors give a full reduction, and commutative factors of any degree give the kernel determinant image, via p-transparency and restriction to (q-1)-primary torsion. The remaining step in this class is isolated as one cyclic torus coset search, solved in a spectral case, with a barrier for monomial-query algorithms. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TorusKernelTensorDeterminants/)
<!-- torus-kernel-20261207:end -->


<!-- gfds-20261207:start -->
### GeneratorFreeDeterminantSystemsOverFiniteFields
Removes the P = BPP hypothesis from the mixed-field multiplicative-system decision used in special-linear tensor isomorphism: deterministic polynomial time, no generators, no factoring of q^e - 1. The squarefree-trace class and two-slice construction become deterministic polynomial given univariate factoring (so in polynomially bounded characteristic), quasi-polynomial for all fields under the announced Extended Riemann Hypothesis; geometric-frame reductions extend to growing fields. Open Question 1.9 remains open. Written proof, not independently audited. [Package](GeneratorFreeDeterminantSystemsOverFiniteFields/)
<!-- gfds-20261207:end -->


<!-- torus-kernel-u1-20261207:start -->
### TorusKernelTensorDeterminants (update)
Adds a Las Vegas algorithm for the cyclic torus coset search whenever some blown-up two-component pencil, for any Frobenius shift of small gcd with the degree, has a nonzero finite rank-drop point, and identifies the residual core as tuples whose semi-invariant ratios are invariant under the component scaling. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TorusKernelTensorDeterminants/)
<!-- torus-kernel-u1-20261207:end -->


<!-- cyca-20261207:start -->
### CyclicAlgebraReductionForSpecialLinearTI
Over a number field K, special-linear isomorphism of tensors isotopic to the multiplication of a Galois field L/K with cyclic Sylow subgroups reduces to ordinary tensor isomorphism by one deterministic many-one query comparing cyclic algebras over the Sylow fixed fields with matrix algebras. The Q(i) class already decides sums of two squares, so TI absorbs a factoring-hard condition; biquadratic fields remain open. Open Question 1.9 remains open. Written proof, not independently audited. [Package](CyclicAlgebraReductionForSpecialLinearTI/)
<!-- cyca-20261207:end -->


<!-- cyca2-20261207:start -->
### CyclicAlgebraReductionForSpecialLinearTI (update)
Corrects the boundary: bounded-order non-cyclic Sylow subgroups (biquadratic fields included) are handled by the bounded-arity volume marker; the open case is multiquadratic fields of growing degree. Written proof, not independently audited. [Package](CyclicAlgebraReductionForSpecialLinearTI/)
<!-- cyca2-20261207:end -->


<!-- structq-20261207:start -->
### TensorStructureQueriesSeeOnlyDeterminants
Barrier theorem for special-linear tensor isomorphism: in a query model containing marks, gadgets on auxiliary sorts, simultaneous and swap/conjugation patterns and adaptivity, every TI query on (T, g T) with T rigid sees g only through its determinant triple, up to probability 2 gcd(n,q-1) q^{-(n-1)} per query. Hence TI_SL in this model needs q^{n-1}/poly queries unless it uses a determinant-reading gadget (tight via individualisation), and determinant gadgets do not give search. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TensorStructureQueriesSeeOnlyDeterminants/)
<!-- structq-20261207:end -->


<!-- twocomm-20261207:start -->
### TwoCommutativeModeTensorDeterminants
When two of the three modes carry covariant finite point data with commutative semisimple point-fixing algebras (any degrees), special-linear tensor isomorphism reduces to ordinary tensor isomorphism over a fixed finite field in deterministic polynomial time: the torus coset search of the one-mode framework becomes linear algebra over an étale multiplier algebra plus one generator-free multiplicative system. Applies to Galois-twisted code tensors, whose ordinary isomorphism contains monomial code equivalence. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TwoCommutativeModeTensorDeterminants/)
<!-- twocomm-20261207:end -->


<!-- lensdeg-20261207:start -->
### DegreeSetsOfRandomThreeManifoldsOntoLensSpaces
For a Dunfield–Thurston random 3-manifold M and an odd prime p, the degree set D(M, L(p,q)) is pZ, pZ plus one square class, or Z, according to the rank of the exponent-p block of the linking form. The limiting probabilities are η_p H(1/p), η_p(G − H)(1/p) and 1 − η_p G(1/p), where G, H are the Rogers–Ramanujan functions and η_p = ∏(1+p^{-j})^{-1}; a degree-one map onto L(p,q) exists with limiting probability 1 − η_p(G+H)(1/p)/2. Targets with b₁ > 0 generically receive only degree 0. Written proof, not independently audited. [Package](DegreeSetsOfRandomThreeManifoldsOntoLensSpaces/)
<!-- lensdeg-20261207:end -->


<!-- pell-avg-20261207:start -->
### RandomPellTypeEquationsOnAverage

Random Pell-type equations x² − by² = a with (a, b) uniform in a box: the proportion of solvable instances is ≪ (log log M)^{-1/2}, and a polynomial-time never-wrong algorithm decides all but that fraction by a small-prime local obstruction, although the family is NP-hard in the worst case. The negative-Pell slice is treated via Koymans–Pagano and Rédei 4-ranks; Levin average-case complexity stays open. Written proof, not independently audited. [Package](RandomPellTypeEquationsOnAverage/)
<!-- pell-avg-20261207:end -->


<!-- langdesc-20261207:start -->
### DeterminantChargeLangDescent
For every tensor over a finite field, the charge group separating special-linear classes inside an ordinary class splits canonically by Lang descent into a geometric part, which is seen by relative invariants and never dies in extensions, and a Kummer part in H^1(F, pi_0 ker det), which is exactly what some finite extension forgets and which no invariant sees. Restriction of scalars and automorphism twists are natural and blind to the charge. Structural result, no reduction; Open Question 1.9 remains open. Written proof, not independently audited. [Package](DeterminantChargeLangDescent/)
<!-- langdesc-20261207:end -->


<!-- structq-u1-20261207:start -->
### TensorStructureQueriesSeeOnlyDeterminants (update)
Extends the determinant-simulation barrier to queries containing copies of nonlinear functorial images of the input (tensor powers, Kronecker products, Schur functors), in direction-consistent form: such queries again see the hidden transporter only through its determinant triple, so determinant-reading constructions of this kind are charge gadgets whose cost is the controller question, not adaptivity. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TensorStructureQueriesSeeOnlyDeterminants/)
<!-- structq-u1-20261207:end -->


<!-- func-hn-20261207:start -->
### RandomNullstellensatzInstancesAndSmalesSeventeenthProblem
Random instances of the Nullstellensatz problem, of degree-bounded Hilbert's tenth problem over C[z] and of Manin's problem over C. At every fixed shape the density of solvable instances tends to 0 or 1 over C (dense systems: solvable iff s ≤ N, with explicit resultant bounds). Over R it tends to a volume fraction, which lies strictly between 0 and 1 as soon as one degree is even. Smale's 17th problem certifies the YES side in average polynomial time for Gaussian inputs, linearisation certifies the NO side only above C(N+d,d) equations, and the Nullstellensatz degree Σ(d_i−1)+1 at s = N+1 shows why. Written proof, not independently audited. [Package](RandomNullstellensatzInstancesAndSmalesSeventeenthProblem/)
<!-- func-hn-20261207:end -->


<!-- defquad-avg-20261207:start -->
### DefiniteQuadricFamiliesOnAverage

For the NP-complete definite family x² + b(z₁²+⋯+z₄²) = A and its indefinite twin, with (A, b) random, the real-place dichotomy appears only above b ≈ √A. There almost every locally solvable definite instance fails, the failures are not Brauer–Manin, and the trivial answer "no" errs with exponentially small probability under the n-bit encoding. Given the factorisation of b, the definite family is decided in expected polynomial time, although it stays NP-complete with the factorisation given. Written proof, not independently audited. [Package](DefiniteQuadricFamiliesOnAverage/)
<!-- defquad-avg-20261207:end -->


<!-- gen-fixedshape-20261207:start -->
### GenericDecidabilityOfManinSystemsAtFixedShape
Random Manin bilinear systems at a fixed shape, coefficients in a height box. For wide shapes (enough right unknowns relative to rows) almost every system obeys an integral Hasse principle with no real condition, so the undecidable problem QBLIN(B) is generically decidable and the solvable density is an explicit Euler product tending to 1; for overdetermined shapes almost no system has a complex solution. The seed "unsolvable for local reasons mod Q" is corrected: no fixed modulus obstructs. Written proof, not independently audited. [Package](GenericDecidabilityOfManinSystemsAtFixedShape/)
<!-- gen-fixedshape-20261207:end -->


<!-- cp2rand-20261207:start -->
### MapDegreesToCP2FromRandomDefiniteFourManifolds
For a random closed definite topological 4-manifold (form drawn from the Siegel mass distribution on unimodular lattices of rank m), the degrees of maps to CP² are {0} together with essentially every integer above m/(2πe), with no positive degree below (1−ε)m/(2πe); the cutoff itself is Sardari's theorem, and an elementary second-moment proof covers all parities. Smoothability has probability exp(−Ω(m² log m)) by Donaldson, so on average the smooth and topological degree sets disagree on an initial segment of length about m/(2πe); the degree question is coarsely decidable in linear time outside an O(log m) window, while errorless heuristics remain open. Written proof, not independently audited. [Package](MapDegreesToCP2FromRandomDefiniteFourManifolds/)
<!-- cp2rand-20261207:end -->


<!-- hasse-dens-20261207:start -->
### IntegralHasseFailureDensitiesForPellAndProductFamilies

A census of integral Hasse failures among locally solvable instances of Manin families. Failures have density zero for a fixed Pell-type form (known) and density α ≈ 0.419 on the negative-Pell slice (Koymans–Pagano), all Brauer–Manin. In the product × Pell stratum the failure density is (1 − 4^{-e})/12, explained by quaternion and descent Brauer–Manin classes. The definite quadric family has failure density 1 above b ≈ √A, and those failures are not Brauer–Manin. Density zero in the full two-parameter Pell box is left as a conjecture. Written proof, not independently audited. [Package](IntegralHasseFailureDensitiesForPellAndProductFamilies/)
<!-- hasse-dens-20261207:end -->


<!-- gen-bands-20261207:start -->
### BandsOfRandomRankOneBilinearSystems
Random systems u^T A_q v = c_q (Manin's problem for B = uv, equivalently BLIN_r) at fixed shape split into five bands by the log canonical class of a (1,1)-complete intersection: integral Hasse for 100%, log general type (integer points not Zariski dense, from the announced Vojta conjecture), curves (generically decidable, genus >= 2 via the announced effective Mordell theorem), finitely many points (density 0 by Hilbert irreducibility), and empty. BLIN_r is generically decidable at every fixed (p, N) outside max(r,N) <= p <= r+N-3, even for r >= 12. Written proof, not independently audited. [Package](BandsOfRandomRankOneBilinearSystems/)
<!-- gen-bands-20261207:end -->


<!-- func-oka-20261207:start -->
### QuadraticEquationsOverEntireFunctionsAndTheOkaPrinciple
Hilbert's tenth problem over entire functions is open, but it is generically decidable on single quadratic equations. Forstnerič's Oka principle for stratified fibre bundles shows that a quadratic equation in m ≥ 2 unknowns has an entire solution whenever its homogenised matrix has rank ≥ 2 at every point and its generic fibre is connected. These conditions hold with probability → 1 and are checked in polynomial time. The same holds for random one-row B-systems with polynomial coefficients. Other results: entire roots in one unknown are polynomials; linear systems behave as over Q[z]; x² − (z³+1)y² = z has entire but no polynomial solutions. Written proof, not independently audited. [Package](QuadraticEquationsOverEntireFunctionsAndTheOkaPrinciple/)
<!-- func-oka-20261207:end -->


<!-- linkrand-20261207:start -->
### RandomLinkingMatricesAndRandomQuadraticEquationsAreGenericallyEasy
A random symmetric integer matrix with bounded independent entries represents every integer as xᵀAx with probability 1 − O(θ^N): small principal blocks certify p-adic universality at every prime and the Eichler–Kneser local–global principle finishes. Hence "is there a class of square d" in a random 4-dimensional 2-handlebody is generically decidable by a linear-time errorless algorithm, while the NP-complete definite instances have exponentially small probability; random single quadratic equations, and the one-top-cell extension problems into S² they induce, are generically solvable in linear time. Written proof, not independently audited. [Package](RandomLinkingMatricesAndRandomQuadraticEquationsAreGenericallyEasy/)
<!-- linkrand-20261207:end -->


<!-- curves-genus-20261207:start -->
### IntegralPointsOnRandomPlaneCurvesByGenus

A genus table for integral points on random plane curves G(x, y) = 0 with dense random coefficients. Random conics have an integral point with probability ≪ (log log H)^{-1/2}, killed by an anisotropic-centre obstruction at about half the primes, so two-unknown quadratic H10 is generically decidable in polynomial time, although NP-hard in the worst case. From degree 3 on, local solvability has positive density and small points are rare (≪ 1/H), while the existence of large points stays open even under the announced height bounds. Fixed-shape quadratic and Thue families are also covered. Written proof, not independently audited. [Package](IntegralPointsOnRandomPlaneCurvesByGenus/)
<!-- curves-genus-20261207:end -->


<!-- gen-randshape-20261207:start -->
### RandomShapeManinSystemsOutsideAWindow
Manin bilinear systems with random shape and i.i.d. balanced coefficients. Wide systems are solvable with probability tending to 1 and a polynomial-time witness (via Nguyen-Wood surjectivity of random integer matrices); overdetermined systems are unsolvable with a mod-2 certificate. So QBLIN(B) is generically decidable under every such shape law that avoids a window, which for B = uv with large coefficients is exactly the fixed-shape middle band max(r_L, r_R) <~ s <~ r_L + r_R. Written proof, not independently audited. [Package](RandomShapeManinSystemsOutsideAWindow/)
<!-- gen-randshape-20261207:end -->


<!-- normchain-20261207:start -->
### NormChainReductionForSpecialLinearTI
Over number fields, TI_SL reduces to TI by one many-one query on tensors isotopic to the multiplication of any Galois extension (multiquadratic of growing degree, non-abelian, non-solvable) and of etale algebras whose factors have small Galois closures. A norm-chain gadget computes the norm of an existentially quantified element one Galois conjugate at a time with bilinear maps only. Also: transfer of number-field TI_SL results to finite fields by lifting is blocked in this form (Lang). Written proof, not independently audited. [Package](NormChainReductionForSpecialLinearTI/)
<!-- normchain-20261207:end -->


<!-- cp3rand-20261207:start -->
### RandomSixManifoldsAndDegreesOfMapsToCP3
For random Wall data of closed smooth simply connected spin 6-manifolds (cup-form coefficients bounded and uniform), every integer is a degree of a map to CP³ except with probability exponentially small in b₂, and maps of each degree are constructed in polynomial time, so the worst-case NP-hardness sits on an exponentially rare parity pattern; for fixed b₂ ≥ 17 and growing coefficients the degree question becomes purely local by Birch's theorem. For the fixed manifolds #_k CP³ the average-case picture is the sums-of-k-cubes table: unconditionally coarsely decidable for k = 2 and k = 4, and for k = 3 coarsely decidable by the mod-9 test exactly under the almost-all statement known conditionally (Wang). Written proof, not independently audited. [Package](RandomSixManifoldsAndDegreesOfMapsToCP3/)
<!-- cp3rand-20261207:end -->


<!-- orb-lexleader-20261207:start -->
### TensorLexLeaderNPComplete
The lexicographically least element of a tensor orbit is NP-complete to compute (decision version, deterministic Karp reductions) for 3-tensor isomorphism, matrix code equivalence, d-tensors with d >= 3 and alternating matrix space isometry, over every finite field; the hardness comes from the minimum distance of codes embedded as diagonal matrix spaces. Since TI over F_q is in NP and coAM (Grochow-Qiao), lex-leaders are not TI-reducible unless PH collapses to its second level. Written proof, not independently audited. [Package](TensorLexLeaderNPComplete/)
<!-- orb-lexleader-20261207:end -->


<!-- func-bil-20261207:start -->
### GenericSolvabilityOfRandomBilinearSystemsOverTheComplexAndRealNumbers
Random Manin B-systems with I + J unknowns and R rows over C obey a zero–one law. The bit is decided by dominance of a linear projection of a Segre cone, and it is computable in randomised polynomial time. The exact threshold is R ≤ I + J − 1 for scalar B and for multiplication maps of number fields, with a different formula for scalar × vector B; that formula kills the naive dimension count. Linearisation gives errorless NO answers above IJ rows. Over R the archimedean places decide: totally imaginary B keep the zero–one law, while a real place gives densities strictly between 0 and 1. Written proof, not independently audited. [Package](GenericSolvabilityOfRandomBilinearSystemsOverTheComplexAndRealNumbers/)
<!-- func-bil-20261207:end -->


<!-- bmpc-20261207:start -->
### BoundedManinProofComplexity
For every fixed nonzero integral bilinear form B, refuting "the Manin B-system S_phi has no solution in the box" costs the same as refuting the 3-CNF phi, up to constant factors in degree, in Nullstellensatz, Polynomial Calculus (every field), bounded-depth Frege and IPS. Hence explicit B-systems need linear PC degree and exponential PC size. Without the box, S_phi is still unsolvable over every characteristic-0 field. Written proof, not independently audited. [Package](BoundedManinProofComplexity/)
<!-- bmpc-20261207:end -->


<!-- cyca3-20261207:start -->
### CyclicAlgebraReductionForSpecialLinearTI (update)
The one-query matching step (Wedderburn plus forgetting the centre) is re-checked and holds. The open case (non-cyclic Sylow subgroups of unbounded order, e.g. multiquadratic fields of growing degree) is settled by the norm-chain query of NormChainReductionForSpecialLinearTI; splitting tests remain blind there. Written proof, not independently audited. [Package](CyclicAlgebraReductionForSpecialLinearTI/)
<!-- cyca3-20261207:end -->


<!-- bgeq-20261207:start -->
### BoundedGroupEquationsNilpotent
Box-bounded solvability of systems of equations in nilpotent groups: NP-complete in a fixed Mal'cev box for every infinite f.g. nilpotent group, so the bounded P/NP-complete boundary is finite abelian versus everything else. In every non-virtually-abelian virtually nilpotent group, coefficient-free systems with fixed central right sides (compiled from feasible Manin 7.2) are NP-complete with constant-size witnesses; for finite nilpotent non-abelian groups the coefficient-free fragment with right sides in gamma_c is NP-complete. Written proof, not independently audited. [Package](BoundedGroupEquationsNilpotent/)
<!-- bgeq-20261207:end -->


<!-- torus-kernel-u2-20261207:start -->
### TorusKernelTensorDeterminants (second update)
Checks the marked-query compilation step against the published tensor-system compiler (it holds once marks are bundled into a bounded number of tensors). Solves the cyclic torus coset search deterministically, with no spectral hypothesis, when one non-label leg is small, giving special-linear to ordinary TI reductions for diagonal-marker tensors with a small data leg, including rank-constant (non-spectral) instances. Proves that generic tensors never have polynomial-size complete rank-point data, so the rank-frame paradigm cannot reach the generic core. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TorusKernelTensorDeterminants/)
<!-- torus-kernel-u2-20261207:end -->


<!-- int-expwit-20261207:start -->
### ExponentialWitnessesForIntegralTensorIsomorphism
Already for 2x2x2 integer tensors (module tensors over the order Z[p sqrt 2]), every isomorphism between some isomorphic pairs has entries exp(c sqrt(p/log p)), so least integral witnesses have bit length exponential in the input size; the transporter is a unit coset. Over Q the same pairs have height-p witnesses, and in every format the least integral witness is bounded by a computable function. Written proof, not independently audited. [Package](ExponentialWitnessesForIntegralTensorIsomorphism/)
<!-- int-expwit-20261207:end -->


<!-- int-expgrp-20261207:start -->
### ExponentialIsomorphismsOfClassTwoNilpotentGroups
The integral Heisenberg group UT_3(Z[p sqrt 2]) and a twisted copy with structure constants O(p^2) are isomorphic, but via the Pfaffian pencil every isomorphism acts on the centre as multiplication by a unit power of exponent at least half the unit index, so for infinitely many p its Mal'cev coordinates exceed exp(c sqrt(p/log p)). Torsion-free class-2 groups of Hirsch length 6 thus need isomorphisms exponential in presentation size. Written proof, not independently audited. [Package](ExponentialIsomorphismsOfClassTwoNilpotentGroups/)
<!-- int-expgrp-20261207:end -->


<!-- gfds2-20261207:start -->
### GeneratorFreeDeterminantSystemsOverFiniteFields (update)
Line-by-line re-derivation of the growing-field geometric-frame reduction: a fifth fixed-q step (membership in the subgroup generated by stabilizer-chain determinants) was missing and is repaired by smooth-order discrete logarithms, so the theorem stands. Nonresidue case list sharpened: unconditional for small characteristic (Shoup), ERH for small l^e (Huang), open exactly when p, ord_l(p) and l^e are all superpolynomial. Written proof, not independently audited. [Package](GeneratorFreeDeterminantSystemsOverFiniteFields/)
<!-- gfds2-20261207:end -->


<!-- int-boxti-20261207:start -->
### BoundedIntegralTensorIsomorphismIsNPComplete
Integral tensor isomorphism with witness matrices in a fixed box [-N,N] is NP-complete for every N >= 1, already for 1x1xc tensors where the unbounded problem is a gcd test; it is not TI-complete unless PH collapses. The same barrier kills cross-characteristic TI reductions routed through bounded integral systems or any NP-hard intermediate. Written proof, not independently audited. [Package](BoundedIntegralTensorIsomorphismIsNPComplete/)
<!-- int-boxti-20261207:end -->


<!-- bhiso-20261207:start -->
### BoundedHeightNilpotentIsomorphism
Deciding whether two torsion-free class-2 nilpotent groups given by integral structure constants admit an isomorphism of height at most N is NP-complete for every fixed N >= 1, even when both inputs present the same group H_3(Z)^k x Z^r. The shear part of the integral automorphism group becomes an l-infinity closest-vector problem; a block-permutation lemma excludes other short isomorphisms. The stem case is open. Written proof, not independently audited. [Package](BoundedHeightNilpotentIsomorphism/)
<!-- bhiso-20261207:end -->


<!-- twocomm-u1-20261207:start -->
### TwoCommutativeModeTensorDeterminants (update)
Checks the weakest step of Theorem C against the published tensor-system compiler (CGQTZ Theorem 4.1 = Futorny-Grochow-Sergeichuk Theorem 1.1): it treats all spaces alike, and point marks in two non-label modes pack into 16 tensors of order at most 3 independent of the number of marks, with exactly the required existence condition. The step holds; no correction needed. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TwoCommutativeModeTensorDeterminants/)
<!-- twocomm-u1-20261207:end -->


<!-- orb-instance-eq-20261207:start -->
### BilinearSystemInstanceEquivalence
Deciding whether two instances of a bilinear system in the input language of Manin Conjecture 7.2 are equivalent under invertible substitutions and row operations is equivalent to 3-tensor isomorphism over every field (fixed target dimension p); the key step reduces tensor isomorphism with pinned mode vectors to plain tensor isomorphism by a rank-separated gadget. Over Z it is decidable (Grunewald-Segal), while semantic equality of solution sets is coNP-complete in a box and Pi01-complete over Z. Written proof, not independently audited. [Package](BilinearSystemInstanceEquivalence/)
<!-- orb-instance-eq-20261207:end -->


<!-- ffbc-20261207:start -->
### FiniteFieldBilinearSystemCounts
For a fixed nonzero bilinear form B over F_q, every B-system has #solutions = [all right sides 0] mod (q-1), with further congruences from radicals and from prime-order symmetries whose fixed spaces pair degenerately; so parsimonious #SAT reductions are impossible unless NP is in RP for q >= 3 and for many forms over F_2. Plain counts are |Aut|-multiples of #SAT for every B, parsimonious when the symmetry group is trivial (only over F_2), and orbit counting is #P-complete under parsimonious reductions for every B and q. Written proof, not independently audited. [Package](FiniteFieldBilinearSystemCounts/)
<!-- ffbc-20261207:end -->


<!-- apti-20261207:start -->
### ApproximateTensorIsomorphismByField
Approximate tensor isomorphism under rank distance (is T within tensor rank k of some isomorphic image of S) is polynomial-time equivalent to the existential theory of the field, for every field: NP-complete over F_q, ER-complete over R, equivalent to Hilbert 10 over Q; over Z it is Sigma_1-complete. Fixed k >= 1 over F_q is open. Written proof, not independently audited. [Package](ApproximateTensorIsomorphismByField/)
<!-- apti-20261207:end -->


<!-- orb-manin-vs-ti-20261207:start -->
### ManinSolvabilityVersusTensorIsomorphism
Box-solvability of Manin bilinear systems (NP-complete for every fixed form) Turing-reduces to tensor isomorphism over F_q only if PH collapses to its second level, since TI over F_q is in NP and coAM; it is Karp-equivalent to bounded-height integral TI given the companion NP-completeness result, and unbounded Manin solvability reduces to no decidable TI variant. The exact-orbit-count template does not reach tensor orbit-closure intersection. Written proof, not independently audited. [Package](ManinSolvabilityVersusTensorIsomorphism/)
<!-- orb-manin-vs-ti-20261207:end -->


<!-- func-fq-20261207:start -->
### RandomBoundedDegreeSystemsOverFiniteFieldPolynomialRings
Solution counts and solvability probabilities for random polynomial systems over F_q and for random degree-bounded instances of Hilbert's tenth problem over F_q[z]. The package gives an exact mean count over F_q[z] and exact second moments for dense systems. As q → ∞ at fixed degrees, square systems have a number of F_q-solutions distributed like the fixed points of a random permutation of Π d_i letters (monodromy is the full symmetric group), so they are solvable with probability ≈ 1 − 1/e. Over F_q[z] this gives a large-q trichotomy, with no zero–one law, in contrast to the complex case. Written proof, not independently audited. [Package](RandomBoundedDegreeSystemsOverFiniteFieldPolynomialRings/)
<!-- func-fq-20261207:end -->


<!-- rigidcore-20261207:start -->
### RigidTensorSpecialLinearCharge
On strongly rigid tensors (almost all tensors for n >= 8) the special-linear charge group is the same for every orbit, of order (q-1)gcd(n,q-1)^2; TI_SL, prescribed-determinant transport and charge computation are equivalent given a TI oracle, and average-case success gives worst-case success on most orbits. Polynomial semi-invariants see only the geometric part, never the Kummer part; random self-reductions stay inside the determinant-simulation barrier model; average-case TI search would close the core but the best known algorithms are exponential (about q^{n/2}, heuristic) and its hardness is a cryptographic assumption. Open Question 1.9 remains open. Written proof, not independently audited. [Package](RigidTensorSpecialLinearCharge/)
<!-- rigidcore-20261207:end -->


<!-- rbset-20261207:start -->
### RealBilinearSystemsAndExistentialTheory
For a fixed nonzero integral bilinear form B, real feasibility of Manin B-systems is existential-theory-of-the-reals complete whenever the centre of the adjoint algebra has a real point, and polynomial-time equivalent to Hilbert Nullstellensatz over C when B is of complex type (e.g. complex multiplication). An explicit form with centre Z[i] is still ER-complete, so the centre alone does not decide; a dichotomy is conjectured. Written proof, not independently audited. [Package](RealBilinearSystemsAndExistentialTheory/)
<!-- rbset-20261207:end -->


<!-- normchain-u1-20261207:start -->
### NormChainReductionForSpecialLinearTI (update)
Checks the weakest step against the full proof of Futorny-Grochow-Sergeichuk 2019 Theorem 1.1 (= CGQTZ Theorem 4.1): every step (identity-block rank comparisons, Krull-Schmidt for quiver representations, scalar normalisations by equations rather than roots) and the ordered-coordinate-algebra slot device are field-free. The norm-chain theorems hold over every number field; no correction. Open Question 1.9 remains open. Written proof, not independently audited. [Package](NormChainReductionForSpecialLinearTI/)
<!-- normchain-u1-20261207:end -->


<!-- archarge-20261207:start -->
### ArithmeticChargeOfConnectedTensorStabilisers
Over fields of characteristic 0, the identity component of the determinant image of Aut(T) is computed from Der(T) by linear algebra, and a multiplicative-circuit gadget (Galois twists, products, constants, real signs via Pfister similitudes) decides in one TI query the whole connected-group contribution to special-linear isomorphism over a number field (norm groups, real signs, Hasse defects), given explicit coradical-torus data. Local-global: the global defect is the finite group Sha_T, trivial for cyclic norm tensors and rigid tensors outside Grunwald-Wang; at good primes the integral local problem is the finite-field problem. Residual over Q: transporter search, rational components, splitting degree; Open Question 1.9 remains open. Written proof, not independently audited. [Package](ArithmeticChargeOfConnectedTensorStabilisers/)
<!-- archarge-20261207:end -->


<!-- structq-u2-20261207:start -->
### TensorStructureQueriesSeeOnlyDeterminants (update 2)
Closes the remaining door of the determinant-simulation barrier: no structure query of subexponential size is a charge query, over any finite field and with no hypothesis on the stabiliser of the explicit gadget (Frattini-minimal lift of SL_n(q)^k plus Landazuri-Seitz and Schur multipliers force a liftable torus; forward and backward copies decouple through commutators). Hence no polynomial reduction TI_SL <= TI exists inside the structure-query model, and fixed-field SL-controllers with arbitrary kernels do not exist below exponential size. Also: two-sided nonlinear copies under a clean-symmetry hypothesis, a character-ratio bound for conjugation slots, and an audit of the original weakest steps (they hold). Open Question 1.9 remains open. Written proof, not independently audited. [Package](TensorStructureQueriesSeeOnlyDeterminants/)
<!-- structq-u2-20261207:end -->


<!-- kumcons-20261207:start -->
### RigidChargeSplittingAndKummerConservation
On strongly rigid tensors, TI_SL splits into one geometric question (product of the three transporter determinants equal to 1) and two single-mode Kummer questions (det g_i an n-th power), the latter vacuous iff gcd(n,q-1)=1. Every algebraic equivariant construction (direct sums with gadgets, coupled sums, Kronecker products, adjoined pieces, Frobenius twists) maps Kummer charge into Kummer charge, so dimension padding cannot remove the Kummer part; algebraic semi-invariants see only the geometric part, finite-group ones see everything. Degree facts (no SL^3-invariants of nxnxn tensors in degree n, none in degree 2n for n>=5) and the mode-3 transformation rule of computable blow-up semi-invariants pin down what a geometric-part routine must do; with such a routine and gcd(n,q-1)=1, TI_SL <= TI on rigid tensors. Open Question 1.9 remains open. Written proof, not independently audited. [Package](RigidChargeSplittingAndKummerConservation/)
<!-- kumcons-20261207:end -->


<!-- stem-short-iso-20261207:start -->
### StemGroupShortIsomorphisms
For every fixed N >= 1, deciding whether two stem torsion-free class-2 nilpotent groups (centre = derived subgroup) admit an isomorphism of height <= N is NP-complete, already with two central generators and on two presentations of the same group H_{2a+1}(Z) x H_{2b+1}(Z). A symplectic transvection inside one Heisenberg factor replaces the radical shear of the earlier non-stem construction. Written proof, not independently audited. [Package](StemGroupShortIsomorphisms/)
<!-- stem-short-iso-20261207:end -->


<!-- no-unique-sol-20261207:start -->
### BilinearSystemsWithoutUniqueSolutions
Over every field, if a fixed bilinear map B has a nontrivial automorphism pair (A, D), no B-system with unknowns on both sides has exactly one solution. Hence #SAT reduces parsimoniously to counting B-system solutions over F_q exactly when the automorphism group of B is trivial (only possible over F_2), the other direction forcing P = NP; this settles the open F_2 parsimony criterion. Written proof, not independently audited. [Package](BilinearSystemsWithoutUniqueSolutions/)
<!-- no-unique-sol-20261207:end -->


<!-- realcentroid-20261207:start -->
### RealBilinearSystemsCentroidDichotomy
Proves the dichotomy for real solvability of fixed-form Manin bilinear systems: if the real centroid of B has a real character the problem is ER-complete (with or without a box), otherwise B is of complex type and the problem is polynomial-time equivalent to the complex Nullstellensatz; the case is decidable from B. For complex multiplication the box-bounded version is ER-complete while the unbounded version is HN_C-equivalent. Written proof, not independently audited. [Package](RealBilinearSystemsCentroidDichotomy/)
<!-- realcentroid-20261207:end -->


<!-- chartorus-20261207:start -->
### CharacteristicPTorusHingeForSpecialLinearTI
In characteristic p the derivation algebra of a tensor sees a torus of its stabiliser only modulo p. A maximal toral subalgebra gives the maximal torus exactly when the stabiliser is smooth and no two weights in a leg are congruent mod p. A 2x2x2 group-algebra tensor in characteristic 2 has a ghost toral subalgebra whose determinant image over F_8 is too small by index 7. The package assembles a deterministic TI_SL to TI reduction for smooth, mod-p-regular stabilisers with logarithmic weight multiplicities, and shows that the torus and component hinges alone cannot reach the strongly rigid stratum. Open Question 1.9 remains open. Written proof, not independently audited. [Package](CharacteristicPTorusHingeForSpecialLinearTI/)
<!-- chartorus-20261207:end -->


<!-- ocihn-20261207:start -->
### OrbitClosureIntersectionInNullstellensatz
Orbit closure intersection for every tensor tuple action of products of general or special linear groups reduces deterministically to the complex Nullstellensatz, via one-parameter subgroups with polynomial-size weights; hence TOCI and SL-product tensor OCI lie in PSPACE and in AM under GRH, and real closure intersection lies in ER. TOCI versus TI remains open; the obstruction is isolated in the continuous conjugators. Written proof, not independently audited. [Package](OrbitClosureIntersectionInNullstellensatz/)
<!-- ocihn-20261207:end -->


<!-- unboxns-20261207:start -->
### UnboxedManinNullstellensatzDegree
For every fixed nonzero integral bilinear form B, the unboxed Manin system S_phi (no solution over C when phi is unsatisfiable) has Nullstellensatz and Polynomial Calculus refutation degree Theta(deg phi) over every field of characteristic 0 (and almost every characteristic p), closing the upper bound left open in BoundedManinProofComplexity. The proof normalises by polynomial frame inverses and lifts local readouts to exact idempotents modulo local ideals. Written proof, not independently audited. [Package](UnboxedManinNullstellensatzDegree/)
<!-- unboxns-20261207:end -->


<!-- torusuni-20261207:start -->
### TorusUnipotentIsometryTensorIsomorphism
Easy side of CGQTZ Question 7.5: when every Jordan size of the asymmetry of B occurs at most once per eigenvalue, Isom(B) is torus x| unipotent, and for p >= 3n tensor isomorphism under Isom(B) is decidable in time poly(n, l, log q) (l = splitting degree of the asymmetry), via a torus-equivariant canonical form for unipotent orbits plus Smith normal form and power-residue tests. Enumerating only the nonabelian Levi part extends the earlier small-Levi criterion to tori of any size; non-split large-l, small characteristic and intermediate nonabelian cases stay open. Written proof, not independently audited. [Package](TorusUnipotentIsometryTensorIsomorphism/)
<!-- torusuni-20261207:end -->


<!-- cube-compact-20261207:start -->
### CompactCertificatesForIntegralCubeIsomorphism
2 × 2 × 2 tensor isomorphism over Z is in NP: witnesses can be exponentially long, but compact witnesses (products of binary-exponent powers of small matrices) are verified deterministically by chains of small ideals. Some witness always has entries ≤ exp(C·H⁴ log H), so the worst-case least witness has bit length 2^{Θ(s)}; for fundamental discriminants the problem is in NP ∩ coNP under GRH. Two explicit non-isomorphic cubes with identical associated quadratic forms (D = 5832) show that a published reduction to principal-ideal testing must keep the coupling of the three ideal multipliers. Written proof, not independently audited. [Package](CompactCertificatesForIntegralCubeIsomorphism/)
<!-- cube-compact-20261207:end -->


<!-- geocharge-20261207:start -->
### GeometricChargeInvariantsOfThreeTensors
In characteristic p, the coefficient of x_1^{p^s-1}...x_n^{p^s-1} in det(sum x_i M_i)^{p^s-1} is a nonzero SL_n^3-invariant of n x n x n tensors with character (d1d2d3)^{p^s-1}. In characteristic 2, degree-n invariants exist and are spanned by the 3D permanent, which reads the whole geometric charge d1d2d3 but is ParityP-hard, while computing the charge relatively lies in FP^NP. Any oracle-free polynomial-time routine for the geometric charge, or any efficient semi-invariant with a nontrivial character, breaks the Ji-Qiao-Song-Yun pseudorandom-action assumption. Exact degree data for n <= 9, and character sums that read Kummer classes, are included. OQ 1.9 remains open. Written proof, not independently audited. [Package](GeometricChargeInvariantsOfThreeTensors/)
<!-- geocharge-20261207:end -->


<!-- seppoly-20261207:start -->
### SeparatingPolynomialsAndTensorIsomorphismRefutations
On GGPS Open Question 7.1 over algebraically closed fields: the Nullstellensatz degree of refuting tensor isomorphism is at most 3D+3 (D = least degree of a polynomial separating one orbit closure from the other tensor) and at least 3 + alpha (alpha = arc approximation exponent). This yields an n-independent second proof of the 2^{O(r^2)} bound, O(r) degree for pairs separated by flattenings, Koszul-Young flattenings or semi-invariant ratios (e.g. unit tensor versus any rank-r tensor), and exact transfer to F_q without field axioms for geometrically non-isomorphic pairs; the poly(r) conjecture stays open. Written proof, not independently audited. [Package](SeparatingPolynomialsAndTensorIsomorphismRefutations/)
<!-- seppoly-20261207:end -->


<!-- pencil-compact-20261207:start -->
### CompactCertificatesForIntegralPencilIsomorphism
For integer tensors of format 2 × n × n whose pencil form det(xM_1 + yM_2) is irreducible over Q, isomorphism over Z is in NP for every n (n part of the input). The tensor is multiplication (Z + Zθ) × L_2 → L_3 in a degree-n field; the two-dimensional mode pins the field isomorphism to at most n choices, and the remaining multiplier is certified in compact form by chains of small ideals. Principal-ideal testing in orders reduces to it. Written proof, not independently audited. [Package](CompactCertificatesForIntegralPencilIsomorphism/)
<!-- pencil-compact-20261207:end -->


<!-- archarge-u1-20261207:start -->
### ArithmeticChargeOfConnectedTensorStabilisers (update)
Computability of the coradical torus data over number fields: all Lie-theoretic data (radical, Levi subalgebra, central torus, Cartan subalgebra, envelope centres, real types) in deterministic polynomial time with no integer factoring; the canonical splitting field is the Galois closure of K[z] (degree up to m!, decidable against any bound); full torus data in time polynomial in the degree of a computed maximal torus via an explicit z-extension; a torus-free class (Levi = image of products of GL_1(A_i), e.g. matrix multiplication over central simple algebras) needs one query via Hasse-Schilling-Maass, never splitting A_i. Rational components: rigidifiers give one query per component, representatives contain TI search, and over Q strongly rigid tensors reduce TI_SL to search plus an n-th-power test. Remaining hinges over Q: search, components, splitting degree, real forms; Open Question 1.9 remains open. Written proof, not independently audited. [Package](ArithmeticChargeOfConnectedTensorStabilisers/)
<!-- archarge-u1-20261207:end -->


<!-- rational-ti-20261207:start -->
### RationalTensorIsomorphismPencilsAndQuaternions
Over Q, tensor isomorphism in every format with a side of length 2 (matrix pencils, pairs of bilinear forms, 2 × 2 × 2 cubes) is in polynomial time with polynomial-height witnesses, via Kronecker invariants and a PGL_2(Q)-equivalence test for binary forms. In the fixed format 4 × 4 × 4 it already encodes conic solvability (deterministically) and quadratic residuosity (randomized), and finding witnesses is factoring-hard under GRH, via quaternion structure tensors and Albert's isotopy theorem. The proposed "definite ⇒ NP-hard" quadric dichotomy is refuted unless NP = coNP. Written proof, not independently audited. [Package](RationalTensorIsomorphismPencilsAndQuaternions/)
<!-- rational-ti-20261207:end -->


<!-- chartorus-u1-20261207:start -->
### CharacteristicPTorusHingeForSpecialLinearTI (update 1)
The torus certificate (rank of the Lie-visible torus equals the dimension of a maximal toral subalgebra) is shown to be sound with no smoothness assumption, correcting an earlier remark, and the maximal toral subalgebra is computable deterministically in every characteristic (known, de Graaf-Ivanyos-Ronyai). This makes the reduction self-certifying: it answers TI_SL correctly or abstains, with no promise, and its only remaining input is a maximally split torus. Smoothness is decidable with an algebraic-independence oracle (AM cap coAM) but is not needed; the p-adic digit stall is not Artin-Schreier root finding but the same split-torus problem; determinant-constrained monomial code equivalence reduces to TI, so it is no hardness source for the residual coset search. Open Question 1.9 remains open. Written proof, not independently audited. [Package](CharacteristicPTorusHingeForSpecialLinearTI/)
<!-- chartorus-u1-20261207:end -->


<!-- skolem-fixed-order-corp-20261207:start -->
### SkolemProblemAtEveryFixedOrderInCoRP
The announced explicit first-zero bound for the Skolem problem is, for each fixed order N, a polynomial in the coefficient size; with the Bacik-Ouaknine-Worrell coRP algorithm for bounded Skolem this puts the Skolem problem of every fixed order in coRP. Consequences: zero-freeness has short Diophantine certificates (via NP = D), NP-hardness at a fixed order would give NP = coNP, and the bound's shape is optimal up to the exponent. Written proof, not independently audited. [Package](SkolemProblemAtEveryFixedOrderInCoRP/)
<!-- skolem-fixed-order-corp-20261207:end -->


<!-- chargeprand-20261207:start -->
### ChargePseudorandomnessForSpecialLinearTI
On strongly rigid tensors, special-linear tensor isomorphism reduces to TI (almost every orbit) if and only if a charge-pseudorandomness assumption relative to a TI oracle fails; for polynomial q the question is which characters of the charge group a TI oracle can compute. The assumption is the canonical form of pseudorandom action that survives a TI oracle, implies TI search is hard even given TI decision and P != NP, follows oracle-free from PRA, and cannot be derived from PRA by black-box reductions. Partial notes on the odd-p Chevalley-Warning invariant (a mod-p count of singular slice combinations) and on coprime invariant degrees. OQ 1.9 remains open. Written proof, not independently audited. [Package](ChargePseudorandomnessForSpecialLinearTI/)
<!-- chargeprand-20261207:end -->


<!-- na-ambiguity-20261207:start -->
### ConstantAmbiguityBarrierForHyperbolicDiophantineProblems
Using the announced uniform count (UniformBombieriLang), every Diophantine problem whose solution sets are hereditarily of general type has constant ambiguity, so it lies in UP_{≤c} ⊆ SPP. Consequences: rational or integral points on bounded-degree curves of genus ≥ 2 (curve and number field in the input), Thue equations of fixed degree ≥ 4 and Thue–Mahler equations with a fixed number of primes are not NP-hard unless NP ⊆ SPP. Any D-representation of an NP-complete language (NP = D, Yu) must have infinitely many fibres containing non-general-type subvarieties, which carry all but boundedly many witnesses. Genus ≥ 2 is sharp: genus 0 and 1 have unbounded counts. Written proof, not independently audited. [Package](ConstantAmbiguityBarrierForHyperbolicDiophantineProblems/)
<!-- na-ambiguity-20261207:end -->


<!-- counting-short-witnesses-20261207:start -->
### CountingSolutionsOfDiophantineEquationsWithShortWitnesses
A counting form of NP = D: every #P function is the quotient of the short-solution counts of two fixed polynomials that share one frame factor, so #P is in FP with two queries to such counts and PP is a comparison of two of them. Using the announced uniform Mordell count, two-unknown families whose fibres are curves of genus at least 2 have counts bounded by a constant, computable with O(1) NP queries, and cannot carry counting hardness unless PH collapses to P^NP. Written proof, not independently audited. [Package](CountingSolutionsOfDiophantineEquationsWithShortWitnesses/)
<!-- counting-short-witnesses-20261207:end -->


<!-- honest-number-rings-20261207:start -->
### HonestDefinitionsOfIntegersInNumberRings
NP = D over a ring of integers, a ring of S-integers or a number field holds iff Z is honestly (with short witnesses) Diophantine in it. Honest definability descends to subfields, so NP = D over any number field implies NP = D over Q; NP = D over O_K implies it over every O_{K,S}; for totally real K the open case reduces to one relation, membership in the order Z + N O_K. Written proof, not independently audited. [Package](HonestDefinitionsOfIntegersInNumberRings/)
<!-- honest-number-rings-20261207:end -->


<!-- na-logspecial-20261207:start -->
### FixedDiophantineFamiliesAndLogSpecialLoci
Which total-space geometry allows a fixed polynomial family F(x, w) = 0 to be NP-hard? None can be excluded globally: by Putnam's trick and NP = D, every NP language is the value set of a polynomial, so the total space may be affine space. Under the announced integral-point Lang–Vojta statement (qualitative only), hardness lives on the closure of the integral points: if it has dimension ≤ 1 the language is in P, and otherwise some component of dimension ≥ 2 that is not of log general type (for surfaces: A¹-fibred, G_m-fibred or log Calabi–Yau) carries it. The Manders–Adleman parabolas and the Pell surface of NP = D realise the first two types. Written proof, not independently audited. [Package](FixedDiophantineFamiliesAndLogSpecialLoci/)
<!-- na-logspecial-20261207:end -->


<!-- index-certificates-20261207:start -->
### IndexCertificatesOfIntegersAreExponentiallyLong
Certifying an integer x as an index (u^m on a norm-one torus, mQ on an elliptic curve, abs(m) >= abs(x)) costs at least c(delta)abs(m) bits on tori and abs(m)^(1/2-o(1)) bits on elliptic curves, unconditionally and uniformly in the group; the announced Lang-Silverman HeightGap sharpens the elliptic bound to m^2/B and gives a uniform counting barrier in every rank. So the Denef, Poonen-type and Kozachinskiy-Pasten-Vidaux definitions cannot give NP = D over O_K or Q. Written proof, not independently audited. [Package](IndexCertificatesOfIntegersAreExponentiallyLong/)
<!-- index-certificates-20261207:end -->


<!-- na-unknowns-20261207:start -->
### FewestUnknownsForNPCompleteFixedDiophantineFamilies
How few unknowns can a fixed NP-complete Diophantine family with a single input have? Over N: one unknown is always in P, and three suffice. The substitution α = β+1 removes one Manders–Adleman parameter, giving an NP-complete family with two parameters and two unknowns, and an NP-complete value set of a polynomial in three natural variables. Over Z, seven unknowns suffice. Under the announced uniform count and integral-point Lang–Vojta statements, any two-unknown example must be fibred over the input line in genus-0 or genus-1 curves on a surface of log Kodaira dimension ≤ 1. Written proof, not independently audited. [Package](FewestUnknownsForNPCompleteFixedDiophantineFamilies/)
<!-- na-unknowns-20261207:end -->


<!-- tisearch-q-20261207:start -->
### HeightBarrierForTensorSearchOverQ

Over Q, structure queries for tensor isomorphism have coset-shaped yes-sets; unipotent lifting shows each one-sided query is a determinant (charge) query or is true with probability at most 6n(n-1)/H on det-1 transporters of height H, independent of query size. So search-to-decision fails in this model already in the height aspect, and real-sign or norm gadgets cannot binary-search transporter coordinates; the two-sided case is partial. OQ 1.9 remains open. Written proof, not independently audited. [Package](HeightBarrierForTensorSearchOverQ/)
<!-- tisearch-q-20261207:end -->


<!-- nc-d2np-20261207:start -->
### TwoUnknownDiophantineEquationsAreNPComplete
Every genus-0 component of a two-unknown equation with two conjugate real places at infinity (Pell type) reduces to one binary quadratic equation with Lagarias certificates; with the announced effective Siegel theorem, D_2(N) is NP-complete and D_2(Z) is in NP. D_2(Z) is NP-hard under Las Vegas reductions via divisors in classes modulo 2^k. Written proof, not independently audited. [Package](TwoUnknownDiophantineEquationsAreNPComplete/)
<!-- nc-d2np-20261207:end -->


<!-- honest-q-geometry-20261207:start -->
### WhereHonestDefinitionsOfIntegersInTheRationalsCanLive
NP = D over Q is equivalent to a short-witness definition of Z in Q. Any such definition has its witnesses on a surface-or-higher W with dense points, superpolylogarithmic point growth and infinitely many real components of the point closure; W is not unirational or abelian, and given the announced Bombieri-Lang it has no general-type quotient (for surfaces: only special rational, K3, Enriques, bielliptic or elliptic surfaces remain). No announced statement conflicts with Bhargava-Burungale or decides NP = D over Q. Written proof, not independently audited. [Package](WhereHonestDefinitionsOfIntegersInTheRationalsCanLive/)
<!-- honest-q-geometry-20261207:end -->


<!-- cuberepair-20261207:start -->
### CouplingRepairForIntegralCubeIsomorphism
Repairs the upper-bound half of Theorem 1.7 of arXiv 2611.00735 (2 × 2 × 2 integer tensor isomorphism vs principality), whose proof drops Bhargava's coupling of the three slice ideals and fails for non-fundamental discriminants. With a coupled criterion (orders, principality, an extended-ideal identity and a regulator-lattice condition on generator logarithms, one conjugation for all slots), the problem is in deterministic polynomial time for negative discriminants and in BQP for positive ones, hence in BQP for all inputs; classical equivalence with principality decision stays open. Written proof, not independently audited. [Package](CouplingRepairForIntegralCubeIsomorphism/)
<!-- cuberepair-20261207:end -->


<!-- local-global-universal-20261207:start -->
### LocalGlobalFailuresOfUniversalDiophantineFamilies
Polynomial-length local certificates (no real zero, no zero modulo a prime) cannot certify the integer insolubility of the fibres of any NP-universal polynomial unless coNP is in MA, so universal Diophantine families violate the local-global principle infinitely often. Under the announced Extended Riemann Hypothesis short primes see every mod-p obstruction in a one-parameter family, and the conclusion becomes: infinitely many fibres soluble over R, modulo every prime and p-adically outside a small bad set, with no integer point. Written proof, not independently audited. [Package](LocalGlobalFailuresOfUniversalDiophantineFamilies/)
<!-- local-global-universal-20261207:end -->


<!-- structq-u3-20261207:start -->
### TensorStructureQueriesSeeOnlyDeterminants (update 3)
Non-central automorphism groups: conjugation-free structure queries need q^{n-1}/(12 gcd [Aut:centre]^R) queries for every T with nontrivial charge; the constant-or-rare dichotomy is false, but one-copy queries obey an exact determinant law, and charge reading through unions over Aut(T) is a genuine reduction exactly when a dense factorisation exists, which needs |Aut T| >= q^{n-1}/poly. Clean symmetry proved for split tensor powers and shown to matter only for two-sided copies; Step 2(b) of Theorem G audited (holds); a coordinate-evaluation model S+ with degree<q equivariant evaluations still has the barrier when gcd(n,q-1)>1, while a barrier for unrestricted coordinate access would imply P != NP. Open Question 1.9 remains open. Written proof, not independently audited. [Package](TensorStructureQueriesSeeOnlyDeterminants/)
<!-- structq-u3-20261207:end -->


<!-- nc-sunit-20261207:start -->
### SUnitEquationsWithPrimesInTheInputComplexityWindow
Under the announced abc over Q, S-unit equations with s input primes are solvable in time n^{O(s)}, so NP-hardness needs polynomially many primes (quasi-polynomial collapse; ETH threshold). Witness counts are n^{o(1)} for s = o(log n) but superpolynomial for some S beyond (log n)^{1.71}. Levin reductions to any Diophantine problem with n^{o(1)} witnesses (Thue F=+-1, bounded-degree genus>=2 points, few-prime Thue-Mahler) collapse PH to Sigma_2. Written proof, not independently audited. [Package](SUnitEquationsWithPrimesInTheInputComplexityWindow/)
<!-- nc-sunit-20261207:end -->


<!-- tisl-index-20261207:start -->
### SpecialLinearTensorIsomorphismIndex

Index of 14 packages on whether special-linear tensor isomorphism reduces to ordinary tensor isomorphism (Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9). They cover new classes where the reduction holds (number-field Galois multiplication tensors in one query, larger finite-field rank-frame classes), barrier theorems (no small determinant-reading gadget in the structure-query model, and a height barrier over Q), and an equivalence of the generic case with a charge-pseudorandomness assumption. The question remains open. Written proofs, not independently audited. [Package](SpecialLinearTensorIsomorphismIndex/)
<!-- tisl-index-20261207:end -->


<!-- norm-form-danielewski-entire-witnesses:start -->
### [NormFormDanielewskiEntireWitnesses](NormFormDanielewskiEntireWitnesses/)
Removes the squarefree and single-ramified-point restrictions from twisted Danielewski surfaces over $\mathcal{O}(\mathbb{C})$ and extends non-rigidity to all finite Galois norm-form Danielewski varieties $N_{L/K}(u_1, \dots, u_m) = p(z, w_1, \dots, w_r)$ via a cohomological norm-one unit surjectivity theorem on finite Galois branched covers of $\mathbb{C}$.
<!-- norm-form-danielewski-entire-witnesses:end -->


<!-- nc-bqde-20261207:start -->
### BinaryQuadraticEquationsNPHardForEveryDiscriminantType
Binary quadratic Diophantine equations over Z are NP-hard under Las Vegas reductions inside every non-parabolic discriminant type: ellipses via n = x^2 + y^2 with residues of x, y mod 2^k (Gaussian primes in ray classes, announced ERH), split hyperbolas via divisors in classes mod 2^k, Pell hyperbolas via D = (2^k m)^2 + 1 (sketch). Parabolas over Z are in NP and coNP. Written proof, not independently audited. [Package](BinaryQuadraticEquationsNPHardForEveryDiscriminantType/)
<!-- nc-bqde-20261207:end -->


<!-- rank-encodings-20261207:start -->
### RankOfDiophantineCircuitEncodings
The rank of a parsimonious Diophantine encoding of a threshold circuit is an artefact of the encoding: the natural gate-by-gate system has strength 1 and Birch singular codimension at most 2 independent of depth, while aggregation plus diagonal dominance gives, for every circuit, a single quadratic equation with nonsingular top form of any signature (at exponential coefficient height). Hence counting zeros of polynomials with nonsingular top form in a fixed box is #P-complete, so a rank dichotomy cannot exploit TC0 structure; local densities of the high-rank encoding are featureless at good primes, and literal low-rank recursion is brute force. Written proof, not independently audited. [Package](RankOfDiophantineCircuitEncodings/)
<!-- rank-encodings-20261207:end -->


<!-- boolean-sphere-20261207:start -->
### BooleanSphereCircleMethodOvershoot
The equation sum(v_i^2 - v_i) = 0 has exactly the 2^N Boolean zeros, height 1 and a nonsingular top form, yet the Birch-Schmidt main term is 0 and the inhomogeneous Hardy-Littlewood main term is (4/sqrt(pi N))(pi e/2)^{N/2}, exceeding 2^N by (pi e/8)^{N/2}. Indefinite quadratic top forms with both inertia indices at least 2 cannot enforce Booleanity outside a box (every zero lies on a line of zeros). High rank does not make the main term accurate at bounded height. Written proof, not independently audited. [Package](BooleanSphereCircleMethodOvershoot/)
<!-- boolean-sphere-20261207:end -->


<!-- cmmain-20261207:start -->
### CircleMethodMainTermsOfEncodedCircuits
Tests whether Hardy-Littlewood main terms of parsimonious Diophantine encodings of TC0 circuits can serve as fast CAPP estimators. They cannot along this route: with Boolean equations every local factor at every good prime equals #SAT exactly (and with fibres the singular series diverges); definite real enforcement makes the singular integral 0; a fixed box gives exponential error even at maximal rank; and the low-rank recursion must fix every input. Written proof, not independently audited. [Package](CircleMethodMainTermsOfEncodedCircuits/)
<!-- cmmain-20261207:end -->


<!-- stepanov-erh-20261207:start -->
### StepanovRouteERHArtinDedekind
Speculative reconstruction of how a Stepanov-type auxiliary-polynomial argument could give RH for Dedekind zetas, Artin holomorphy and the Dedekind conjecture, as announced (statements only) by Alpöge and coauthor. Bombieri's proof is matched step by step to arithmetic inputs: three are known, and two new interfaces (a Frobenius-twisted self-product, a half-Frobenius) are isolated. The Siegel-zero obstruction is located in the twist step, and "continuing over the line" is read as removing poles of Artin L-functions on the critical line. Includes a short proof that Artin implies the compositum form of Dedekind, and falsifiable predictions. Speculative reconstruction, not independently audited. [Package](StepanovRouteERHArtinDedekind/)
<!-- stepanov-erh-20261207:end -->


<!-- birch-irreducibility-20261207:start -->
### BirchIrreducibilityOfCircuitEncodings
If the top forms of a polynomial system satisfy N - dim V* >= R + 2 (much weaker than Birch's condition), the complex solution variety is irreducible; so no encoding of a circuit in which the input bits are finite-valued on the complex variety can satisfy the hypotheses of the circle method once the circuit has two accepted inputs. Encodings with finitely many integer zeros get the main term 0 in every applicable regime, and for Booleanness imposed by a fixed box the scale-1 main term misses even the full cube by a factor tending to 0 or infinity. The circle-method route to counting encoded circuits fails at the main-term step. Written proof, not independently audited. [Package](BirchIrreducibilityOfCircuitEncodings/)
<!-- birch-irreducibility-20261207:end -->


<!-- absolute-shtuka-requirements-20261207:start -->
### AbsoluteShtukaRequirementsAndCandidates
Speculative reconstruction, from announced statements only, of what an "absolute shtuka" must be: the released arithmetic BMY/Szpiro/abc constants are exactly the function-field Kodaira–Spencer constants, so the definition must give Spec O_F both a Frobenius on a self-product (for Stepanov) and an absolute derivation (for Kodaira–Spencer). Kills the λ-structure of Z alone, the Borger/Durov self-products and perfect settings; reads ψ(x) as a diagonal–Frobenius intersection on Spec Z[q] via log Φ_n(1) = Λ(n); proposes a Habiro/prismatic shtuka with Adams Frobenii and a connection satisfying Nφ_m = mφ_mN (Cartier in char p, Fontaine's relation p-adically). Written proof, not independently audited. [Package](AbsoluteShtukaRequirementsAndCandidates/)
<!-- absolute-shtuka-requirements-20261207:end -->


<!-- gaussian-main-terms-20261207:start -->
### GaussianMainTermsOfThresholdCircuits
On the Boolean cube the circle-method main term of a threshold circuit is its acceptance probability under Gaussian inputs. Composing any depth-d threshold circuit with a sign layer, or with a +-1 Hadamard layer (the most regular bottom layer possible), gives a depth-(d+1) circuit whose Gaussian main term equals the acceptance probability of the original exactly, so evaluating main terms is as hard as CAPP one layer down (for d = 2, the THR o THR frontier). The "rank dichotomy" recursion on the cube is the known regularity-lemma plus invariance-principle method; no new count was obtained. Written proof, not independently audited. [Package](GaussianMainTermsOfThresholdCircuits/)
<!-- gaussian-main-terms-20261207:end -->


<!-- engtarget-20261207:start -->
### ExactTargetsForAlgorithmicTC0LowerBounds
Pins down exactly which circuit-analysis algorithm would give TC0 lower bounds (Chen-Williams PCPP connection, Murray-Williams NQP, Chen-Lyu-Williams almost-everywhere, Chen-Tell bootstrapping), with a gap table against the best known threshold-circuit algorithms. Translated into lattice-point counting of a parsimonious encoding, the leading forms depend only on the gate count, so a circuit accepting everything and one accepting nothing share every rank invariant and, at depth 1, the whole Birch-normalised main term; parsimonious encodings with equation-enforced Booleanness are never in Birch's range. Barriers (relativisation, algebrisation, natural proofs, locality) are stated exactly. Written proof, not independently audited. [Package](ExactTargetsForAlgorithmicTC0LowerBounds/)
<!-- engtarget-20261207:end -->


<!-- engtarget2-20261207:start -->
### ExactTargetsForAlgorithmicTC0LowerBounds (update)
Gap table updated with the 2026 depth-2 result: an acceptance-probability estimator for XOR of two n^{2.5-eps}-size THR o THR circuits in 2^{n-n^{Omega(eps)}} time, and the resulting E^NP lower bound against n^{2.5-eps}-size THR o THR (Chen-Tal-Wang). The depth-2 gap to the NEXP target is now n^{2.5-eps} gates versus every polynomial. Written proof, not independently audited. [Package](ExactTargetsForAlgorithmicTC0LowerBounds/)
<!-- engtarget2-20261207:end -->


<!-- zp-forensics-20261207:start -->
### ZilberPinkStatementForensics
Reads all 41 announced Lean statements (Alpöge and coauthor, December 2026) as evidence about the method. Arithmetic BMY, Height and "MilnorWood" files are one arithmetic Arakelov inequality; the Ackermann ladder (stated as jump^[j] V <= ack(12+j)) measures descent depth; the Zilber–Pink files encode an effective Pila–Zannier proof (count C(delta,e) D^(1/e), large Galois orbits, level-M Baily–Borel models), with large Galois orbits reconstructed via uniform Bombieri–Lang on level covers and ten falsifiable predictions. Speculative reconstruction from announced statements only; no proof has been released. Written argument, not independently audited. [Package](ZilberPinkStatementForensics/)
<!-- zp-forensics-20261207:end -->


<!-- sharp-arakelov-dag-20261207:start -->
### SharpArakelovDiophantineDAG
Speculative reconstruction, from the 41 released statement files only, of the Diophantine half of the December 2026 Alpöge et al. announcement. The proposed master statement is a sharp arithmetic Arakelov (Milnor–Wood) inequality, with abc, the sharp Mordell psi-height bound, the abelian Faltings-height bound (slope g/2) and the arithmetic BMY file as instances. It comes with a cited derivation graph to the remaining results, a transported Riemann–Hurwitz / Higgs-bundle core argument with the new input isolated as an interface, proofs of several consistency facts, and a kill list. Written proof, not independently audited. [Package](SharpArakelovDiophantineDAG/)
<!-- sharp-arakelov-dag-20261207:end -->


<!-- index-20261207:start -->
### AlpogeCommonProofReconstruction
Index for four analyses that reconstruct a single proof behind the December 2026 Alpöge et al. announcement from its 41 released statements: an absolute Frobenius-plus-log-derivation structure on Spec O_F, giving a sharp arithmetic Arakelov inequality (abc, Szpiro, Mordell, Vojta for curves) and a Stepanov-type proof of ERH/Artin/Dedekind, with effective Zilber–Pink by an effective Pila–Zannier argument. Lists agreements, three tensions, elementary results proved and falsifiable predictions. Speculative reconstruction; written proof, not independently audited. [Package](AlpogeCommonProofReconstruction/)
<!-- index-20261207:end -->


<!-- kill-sanity-20261207:start -->
### FunctionalHexagonSanityTests
Tests whether the Hexagon VP != VNP method can give functional (Boolean-cube) lower bounds. It cannot as a method: a planting lemma shows that the block-multilinear and low-degree parts read by the inside-the-circuit steps can be set arbitrarily at O(n) extra gates, and an explicit dual-rail certificate polynomial is formally Hexagon-hard over every field yet AC0 on the cube. A functional flat-case rate would imply P not in SIZE(n^c) for every c; multilinearisation repairs with constructive large measures are natural proofs. Written proof, not independently audited. [Package](FunctionalHexagonSanityTests/)
<!-- kill-sanity-20261207:end -->


<!-- hc-boolean-transfer-20261207:start -->
### FunctionalHamiltonianBooleanTransfer
Exact transfer from functional (Boolean-cube) arithmetic lower bounds to Boolean circuits: over F_2 the functional circuit size of the directed Hamiltonian cycle polynomial equals the {AND,XOR} circuit size of parity of directed Hamiltonian cycles, so a superpolynomial functional bound is equivalent to parity-P not in P/poly (Mod_pP for perm, odd p). Given the formal VP != VNP bound for HC claimed in hexagon:2611.00954v1, any functional-to-formal reduction for HC over F_2 is itself equivalent to parity-P not in P/poly. Written proof, not independently audited. [Package](FunctionalHamiltonianBooleanTransfer/)
<!-- hc-boolean-transfer-20261207:end -->


<!-- functional-formal-gaps-20261207:start -->
### FunctionalFormalGapsAndGridExtension
Tests which restrictions make cube-functional arithmetic circuits formal. A labelled-walk polynomial has a homogeneous ABP of exact degree agreeing with it on the cube, yet (given the HC bound of hexagon:2611.00954v1, with Hrubes's multilinearisation hardness as the known general form) needs superpolynomial formal circuits; only individual degree 1 rescues, and over F_2 that is a weak Boolean model. For the permanent mod odd p, cube-functional circuits extend to all of F_p^n by 0/1 gadgets; the exact failing step is reduction mod x^p - x. Written proof, not independently audited. [Package](FunctionalFormalGapsAndGridExtension/)
<!-- functional-formal-gaps-20261207:end -->


<!-- obstructions-frob-deriv-20261207:start -->
### ObstructionsAbsoluteFrobeniusDerivation
Obstruction statements for any absolute Frobenius-plus-derivation structure on Spec O_F of the kind reconstructed from the December 2026 announcement: Frobenius lifts at all primes on O_F force F = Q; the Cartier relation N phi_m = m phi_m N gives no net global saving under the product formula; the Riemann-Roch genus of a Stepanov route must grow with the scale (Littlewood); class-wise Stepanov upper bounds already give ERH and Artin GRH off the line. No main conjecture is proved. Written argument, not independently audited. [Package](ObstructionsAbsoluteFrobeniusDerivation/)
<!-- obstructions-frob-deriv-20261207:end -->


<!-- reach-consequences-20261207:start -->
### FunctionalVPVNPBooleanConsequences
What a functional (Boolean-cube) version of the claimed VP != VNP bound for the Hamiltonian-cycle polynomial would imply: over F_2 it is literally a Boolean circuit bound, giving parity-P not in SIZE(2^{c(log n)^{4/3}}) almost everywhere, hence PP, PSPACE, EXP not in P/poly, P != PSPACE and subexponential derandomisation; the ineffective threshold is harmless. NP not in P/poly is shown equivalent to the same functional bound restricted to digraphs with at most one Hamiltonian cycle (Valiant-Vazirani), so the decision/counting gap is exactly that restriction; the quasi-polynomial rate is too weak for the Forbes-Kumar-Saptharishi ACC0 route. Written proof, not independently audited. [Package](FunctionalVPVNPBooleanConsequences/)
<!-- reach-consequences-20261207:end -->


<!-- reach-constdepth-20261207:start -->
### FunctionalConstantDepthRung
A ladder of functional (Boolean-cube) lower-bound statements for the Hamiltonian-cycle polynomial and the permanent, each with its exact Boolean meaning. Constant-depth arithmetic circuits over F_p equal AC0[MOD_p, MOD_{p-1}] functionally (AC0[6] for p = 3), and over Q they contain TC0. Multilinear, depth-3 and F_2 constant-depth rungs are known; the lowest open rung is constant depth over F_p (p odd) or Q, where the formal bound is already known (Limaye-Srinivasan-Tavenas, Forbes), so the remaining gap is exactly an AC0[6]- or TC0-type lower bound. Written proof, not independently audited. [Package](FunctionalConstantDepthRung/)
<!-- reach-constdepth-20261207:end -->


<!-- meth-cube-20261207:start -->
### HexagonMethodOnTheBooleanCube
A step-by-step survival table for the Hexagon VP ≠ VNP proof when "the circuit computes HC" is weakened to agreement on the Boolean cube, a small grid, or the cube with polynomial degree. The spectral/CAT(0) part, the field reduction and the substitution steps survive. Both steps that read inside the circuit are erased by a fixed input substitution on every finite grid, for every substitution-closed circuit class. Vertex-table repairs are refuted in the flat case. Degree ≤ m functional circuits for HC_m remain open. Written proof, not independently audited. [Package](HexagonMethodOnTheBooleanCube/)
<!-- meth-cube-20261207:end -->


<!-- twisted-stepanov-erh-20261207:start -->
### TwistedStepanovBoundsEquivalentToERH
The arithmetic version of Bombieri's twist step: for L/Q Galois, one-sided prime-count bounds at exponent θ for every Chebotarev class are equivalent to ζ_L being zero-free (and all Artin L-functions of L/Q holomorphic) on Re s > θ; the base of the twist step is Q itself, using only ζ(σ) < 0 on (0,1). Untwisted bounds for all fields follow from "ERH except real zeros" and can never exclude Siegel zeros, so a Stepanov-type proof of ERH must bound the twisted counts. ERH itself remains OPEN; written argument, not independently audited. [Package](TwistedStepanovBoundsEquivalentToERH/)
<!-- twisted-stepanov-erh-20261207:end -->


<!-- ks-szpiro-abc-20261207:start -->
### ArithmeticKodairaSpencerSzpiroAbc
A precisely stated Kodaira–Spencer axiom over number fields (finite local calculus, archimedean log-derivative lemma, degree formula with log|D_K|) implies uniform abc and Szpiro with the coefficients announced in December 2026 (statements only); conversely abc implies the axiom, so as a numerical statement it is exactly abc, and abc is equivalent to j-height Szpiro with explicit constant transfer (1 ↔ 6) via the orbifold-étale Legendre cover. Also: the discriminant coefficient 1 is forced (elementary quadratic family), an axiom with error o(√h/log h) is killed by Stewart–Tijdeman, and the classical derivative of a point is torsion-valued, isolating the single missing datum. abc and Szpiro remain open. Written proof, not independently audited. [Package](ArithmeticKodairaSpencerSzpiroAbc/)
<!-- ks-szpiro-abc-20261207:end -->


<!-- adams-legs-20261207:start -->
### AdamsFixedPointsForceLegs

Tests precise constructions of an "absolute self-product" with Adams Frobenii q -> q^m and a derivation N with N F_m = m F_m N (Habiro line, Borger torus, Tate curve over Z((q))). Proves that a Frobenius family regular at a fixed point has commuting fibre Frobenii, which H^1 of an elliptic curve over Q does not admit on any positive-density set of primes (non-CM), so the diagonal q = 1 must be a leg; the only Adams-compatible derivation is theta (transversal to the diagonal); Adams-fixed q-deformations have torsion Kodaira-Spencer class; the trace axiom on the Habiro line is a Farey identity with no RH content. abc and ERH remain open. Written argument, not independently audited. [Package](AdamsFixedPointsForceLegs/)
<!-- adams-legs-20261207:end -->


<!-- buium-wieferich-20261207:start -->
### BuiumGluingWieferichObstruction
Tests Buium's p-derivations as an arithmetic Kodaira–Spencer datum for abc, as predicted by a reconstruction of the December 2026 announcement (statements only). The local axioms hold exactly at every unramified prime, the datum vanishes only at roots of unity, and it is missing exactly at ramified primes (where log|D_K| must come from); but the glued degree over Q equals log c − log rad(abc) plus a weighted Wieferich sum, so the degree formula is equivalent to abc strengthened by finiteness of Wieferich primes in every base, killed if base-2 Wieferich primes are infinite, and discarding the Wieferich zeros returns abc itself. abc remains open. Written proof, not independently audited. [Package](BuiumGluingWieferichObstruction/)
<!-- buium-wieferich-20261207:end -->


<!-- arith-stepanov-qline-20261207:start -->
### ArithmeticStepanovInterfacesQLine
Bombieri's Stepanov chain written over Spec O_K: arithmetic linear algebra, the product-formula degree bound and an abstract "Stepanov datum" theorem are proved, with a calibration (multiplicity x^α gives a zero-free half-plane Re s > 1 − α). Constraints proved on any candidate square (on Spec O_K alone the method is Chebyshev's; one factor must be geometric; multiplicity cannot come from power maps or Frobenius lifts), the naive q-line/Habiro Frobenius is killed (its zeta would be exp(ζ − 1)), and a q-line extremal problem bounding ψ(x) is set up, with its key limit OPEN. ERH remains OPEN; written argument, not independently audited. [Package](ArithmeticStepanovInterfacesQLine/)
<!-- arith-stepanov-qline-20261207:end -->


<!-- audit-shtuka-r3-20261207:start -->
### AuditAbsoluteShtukaProgrammeRound3
Line-by-line audit of five packages that tried to construct the absolute Frobenius-plus-derivation structure reconstructed from the December 2026 announcement and to derive abc/Szpiro and ERH from it: all claims pass except one gap and one failure. New: by Littlewood's theorem the proposed Stepanov interface list with scale-independent errors is jointly false, so any Stepanov transport needs a loss growing with the scale; eight features forced on any construction are collected. No main conjecture is proved. Written argument, not independently audited. [Package](AuditAbsoluteShtukaProgrammeRound3/)
<!-- audit-shtuka-r3-20261207:end -->


<!-- size-wires-20261207:start -->
### WireCountLowerBoundsFromTensorContraction
Conditional on Theorem D.1 (Boolean tensor contraction) of the October 2026 ETH-refutation paper, some language in E^NP needs more than c m sqrt(log m) wires infinitely often, even for unbounded-depth circuits mixing binary gates, symmetric and threshold gates of any fan-in, and arbitrary gates of fan-in up to m^0.8; threshold and symmetric gates enter the contraction at cost below 3 edges per input wire. The exponent 1/2 is shown to be the exact limit of this route, NQP/NEXP versions are killed, and the almost-everywhere version needs the Chen-Lyu-Williams constant K = 1. Written proof, not independently audited. [Package](WireCountLowerBoundsFromTensorContraction/)
<!-- size-wires-20261207:end -->


<!-- thr-engine-20261207:start -->
### ThresholdGatesInTheETHCountingEngine
Threshold gates enter the counting routine of "The Exponential Time Hypothesis is False" natively, as one polynomial factor each with no auxiliary variables, so depth-two threshold circuits with linearly many wires and polynomial weights are counted in subexponential time (a consequence of the paper). A proved limit of the paper's Taylor-recovery routine (product degree d >= C n sqrt(log n) forces more than 2^n work), together with degree lower bounds for threshold factors including the mod-2^l truncation, shows that polynomial-size THR∘THR, MAJ∘MAJ, SYM∘k-CNF and ACC∘THR are not improved; NEXP not in THR∘THR is not advanced. Written proof, not independently audited. [Package](ThresholdGatesInTheETHCountingEngine/)
<!-- thr-engine-20261207:end -->


<!-- kill-limits-20261207:start -->
### LimitsOfTheETHRefutingCounterForLowerBounds
Adversarial verdicts on feeding the subexponential #k-SAT counter (Boolean tensor contraction, 2^{O(s/sqrt log s)} for s edges) into algorithms-to-lower-bounds theorems. The engine is nontrivial only up to about n sqrt(log n) wires, which kills the NEXP, NQP, almost-everywhere and THR∘THR targets; only Williams' SAT template survives, and that is the source paper's own Corollary 1.4. Also: width enters only through sparsification, the symmetric-gate part of the wire-count extension is implied by Corollary 1.4, and the counter relativises and localises exactly up to its degree cap. Written proof, not independently audited. [Package](LimitsOfTheETHRefutingCounterForLowerBounds/)
<!-- kill-limits-20261207:end -->


<!-- core-engine-20261207:start -->
### SubexponentialCountingEngineInGeneralForm
Extracts the counting engine of OpenAI's ETH-refutation paper in general form: arbitrary sum-product with product degree d, tensor contraction of any #CSP by total length L in 2^{O(L/sqrt log L)}, and F2 systems with effective size O(kn log(Bw)). Proves that the sqrt(log n) saving is tight for both of the paper's frameworks as specified, locates exactly where k, m and sqrt(log n) enter, and compares with Lokshtanov–Paturi–Tamaki–Williams–Yu, Björklund–Kaski–Williams and Dinur. Written proof, not independently audited. [Package](SubexponentialCountingEngineInGeneralForm/)
<!-- core-engine-20261207:end -->


<!-- size-magnif-20261207:start -->
### MagnificationGapForCountingLowerBounds
Measures exactly why the c m sqrt(log m) lower bound for E^NP obtained from the October 2026 subexponential #k-SAT counter does not reach hardness magnification: magnification needs N (log N)^e for every e or N^{1+eps}, for a specific PH or sparse NP problem, while the route stops at exponent 1/2 and certifies only a diagonal E^NP language. It also proves the route is local: from the McKay-Murray-Williams construction, search-MCSP has O(N (s log s)^2)-wire circuits with polylog-fan-in arbitrary gates, and any edge-cost tensor-contraction counter yields lower bounds valid against such gates, so no speed-up of that counter can deliver the magnification hypothesis. Written proof, not independently audited. [Package](MagnificationGapForCountingLowerBounds/)
<!-- size-magnif-20261207:end -->


<!-- resolution-semistable-decidability-20261207:start -->
### ResolutionConditionalSemistableDecidability
Two recent conditional theorems rest on the same resolution-of-singularities machine: existence of strictly semistable formal models for smooth rigid spaces, and Denef–Schoutens decidability of the existential theory of Laurent-series fields. We pin down which facet each one needs. Positive: if the machine delivers strong embedded resolution over a finite field, then the existential theory of F_q((t)) and F_q[[t]] is decidable (reduction re-derived by restriction of scalars), the Manin projective-scheme decision problem over those rings is solvable, and an equicharacteristic tier of our Hilbert's-tenth results goes unconditional. Negative: the narrow ideal lemma used for semistable reduction does not entail the embedded-resolution statement decidability needs, and semistable reduction of smooth rigid spaces cannot resolve the genuinely singular loci the decision procedure consumes; over p-adic bases existential decidability is already unconditional, so the live case is the equicharacteristic field. Written proof; geometric existence inputs conditional and not independently audited. [Package](ResolutionConditionalSemistableDecidability/)
<!-- resolution-semistable-decidability-20261207:end -->


<!-- cfi-count:start -->
### CFIProductSystemCountIdentity
The Cai–Fürer–Immerman construction over Z_m encodes a linear system whose solvability is one global twist Σc − Σb; its gadget graph M has #IS(M) = Σ_{S⊊V} m^{d(S)} + [Σc−Σb=0]·m^{β(B)}. We reprove this identity independently and unconditionally over every Z_m by an incidence/boundary-map argument, and deduce that solvability is detected by a single residue of #IS(M) modulo any prime p∤m (opposite parity for odd m). Crossing with our coMod_mL box-CSP family, the counting query "#IS is even" inherits non-definability in uniform rank logic IFP+R (via Lichter) and a 2^{Ω(N)} symmetric-circuit lower bound. Written proof, not independently audited; the identity is reproved, the corollaries rest on refereed results. [Package](CFIProductSystemCountIdentity/)
<!-- cfi-count:end -->


<!-- oka-semiabelian-rigidity-20261207:start -->
### OkaFibresAndSemiAbelianTorsorsAreNotRigid
A Diophantine definition of the exponential family {(c, e^{cz})} over entire functions needs a rigid witness of transcendence degree at least 2. Using the Oka principle with jet interpolation, no witness whose resolved closure is spray-fibred is rigid; this covers all twisted forms of flexible and Gromov-elliptic families, including twists whose symmetries are not algebraic over C(z). Witnesses on semi-abelian families with torus-stable divisor are also never rigid: unconditionally for a constant abelian quotient and divisor, and under the family big Picard hypothesis in general. Written proof, not independently audited. [Package](OkaFibresAndSemiAbelianTorsorsAreNotRigid/)
<!-- oka-semiabelian-rigidity-20261207:end -->


<!-- indep-vs-decid:start -->
### SetTheoreticIndependenceVersusTheDecidabilityHierarchy
A context note separating two "undecidabilities". Our solvability problems over function, Witt and sequence rings are Σ¹₁ or projective, hence Shoenfield/Mostowski-absolute, so no instance or classification statement can be ZFC-independent by forcing or inner models. By contrast the three Erdős independence results recently formalised — #1127 (equivalent to CH), #623 and #474 (measurable-relative) — are Σ²₁ or large-cardinal statements sitting strictly above the Shoenfield ceiling; the two hierarchies bound each other nowhere, the dividing line being the cardinality of the solution space. Builds on and credits LogicalFormOfDecidabilityQuestions Theorem 6. Written exposition, not independently audited. [Package](SetTheoreticIndependenceVersusTheDecidabilityHierarchy/)
<!-- indep-vs-decid:end -->


<!-- differentiable-germs-plane-20261207:start -->
### DifferentiableGermProblemsInThePlane
C^k germ problems at 0 in R^2 (finite k) remain open, but are bracketed: a C^k solution of high enough order (a threshold from strong Artin approximation, any dimension) forces an analytic one, so Sol(C^inf) is the intersection of all Sol(C^k). In the plane, a continuous solution with prescribed k-th order asymptotics is a decidable necessary condition, and a nondegenerate rescaled limit is a decidable sufficient condition; both are strictly separated from C^k solvability by explicit examples. Written proof, not independently audited. [Package](DifferentiableGermProblemsInThePlane/)
<!-- differentiable-germs-plane-20261207:end -->


<!-- congruent-r3-20261207:start -->
### CongruentNumbersInsideThreeProductSystems
The congruent-number problem, and rank positivity for every elliptic curve over Q with full rational 2-torsion, reduce to finitely many instances of the residual class R_3 of three-product systems (support-3 stratum). The trivial solutions are removed not by an inequation but by 2-descent classes at the bad primes, which are congruence conditions. Hence a decision procedure for H_3 would decide congruent numbers unconditionally. Written proof, not independently audited. [Package](CongruentNumbersInsideThreeProductSystems/)
<!-- congruent-r3-20261207:end -->


<!-- almost-bipartite-box-csp:start -->
### AlmostBipartiteBoxCSP
The odd-cycle transversal of the conflict graph is the exact parameter controlling polynomial-time optimisation of the box constraint families (box B-systems, box tensor-isomorphism, lex-leader). Given an odd-cycle transversal of size k, MIN-deletion is approximated within additive k in linear time — ratio 2−ε when k ≤ (1−ε)τ — and solved exactly in 2^k·linear time, via the almost-bipartite vertex-cover certificate (re-derived here). Conversely the canonical 3-SAT→box reduction has oct ≥ m and τ = n+2m, a Θ(τ) packing of vertex-disjoint 3-clause triangles, so the certificate gives no approximation or parameterised handle on the hard core; all optimisation hardness is localised in the triangles, the binary fragment being bipartite and linear-time solvable. Uses Hexagon 2612.00716 (unaudited) only for its linear-time König certificate. Written proof, not independently audited. [Package](AlmostBipartiteBoxCSP/)
<!-- almost-bipartite-box-csp:end -->


<!-- number-fields-from-bb-20261207:start -->
### HilbertTenthOverNumberFieldsFromZDiophantineInQ
What "Z is Diophantine in Q" (Bhargava–Burungale) gives for number fields K ≠ Q, checked against the sources. H10(O_K) is unconditional (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman). For the field K nothing follows from BB alone: Pasten–Vidaux need abc over K, and Sun's quadratic fields use OpenAI's announced 2-converse. Proved: unconditionally, Z Diophantine in K ⇔ O_K Diophantine ⇔ parameter-free DPRM for K, and under BB this is also equivalent to the existence of a Diophantine set between Z and Q up to finite error. The abc input is isolated as an inequality needed only for irrational points. Written proof, not independently audited. [Package](HilbertTenthOverNumberFieldsFromZDiophantineInQ/)
<!-- number-fields-from-bb-20261207:end -->


<!-- line-scheme-recognition-dichotomy:start -->
### LineSchemeRecognitionDichotomy
Where does line-scheme recognition (rank-3 matroid realisability = faithful direction-injective orthogonal representation of the Levi graph, the Kochen–Specker embedding problem) sit against the rank-4/degree-2 polynomial island for straight-segment representations of Hexagon 2612.00706? We prove a clean polynomial island: line-schemes of point-degree ≤ 2, of ANY rank, are realisable over every infinite field iff no two points share the same pair of lines (linear-time test), and when realisable they have rational coordinates — so the Hilbert's-tenth hardness over Q cannot appear below point-degree 3. The reason is that at degree ≤ 2 every incidence is structurally free (a point on two lines is their intersection), so no equations couple the lines. The hardness axes are transposed from segments: rank is free for line-schemes while point-degree carries the difficulty (the first constraint is a concurrence det(y_a,y_b,y_c)=0). The general-case hardness quoted as backdrop is CONDITIONAL on unaudited Hexagon inputs; the island is proved outright. Written proof, not independently audited. [Package](LineSchemeRecognitionDichotomy/)
<!-- line-scheme-recognition-dichotomy:end -->


<!-- witt-const-not-frob:start -->
### WittClassConstantCannotReplaceFrobenius
Over the big Witt vectors W(Z), Hilbert's tenth problem is Σ⁰₁-complete in the ring language but Σ¹₁-complete once a Frobenius or Verschiebung operator is added. We show the jump is carried by the operator's index shift, not by any element: in the ghost model every ring term in variables and named constants is coordinate-local, so naming a fixed class (the Fermat big-Witt class K = [1+x]−[x]−[1], whose specialisation K(m) is an explicit Teichmüller combination) yields only a Dwork-coherent product of integer fibres — Σ⁰₁-complete, and arithmetical (within Π⁰₂) for nondegenerate systems, never Σ¹₁. The class invariants Θ_p(K)≠0, the non-decomposable defect Δ_{q,l}, and the rational/Fibonacci E-realisation are all complexity-inert. Written proof, not independently audited. [Package](WittClassConstantCannotReplaceFrobenius/)
<!-- witt-const-not-frob:end -->
