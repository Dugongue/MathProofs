# Hypothetical P = BQP across the top-thirty results

This package follows [Four consequences of a hypothetical P = BQP](../HypotheticalPBQPCrossovers/README.md). It asks what the hypothesis does to the results in the MathProofs top-thirty list, and records the unconditional mathematics found along the way. Result numbers follow the 30 November 2026 reassessment of that list, not the order on the [PortfolioTop30](../PortfolioTop30/README.md) page; each entry is linked directly.

**Three hypotheses, kept apart.**
- **(L)** $\mathsf P=\mathsf{BQP}$ for languages.
- **(Pr)** $\mathsf{PromiseP}=\mathsf{PromiseBQP}$. This gives deterministic additive estimates of quantum acceptance probabilities.
- **(S)** Classical sampling of quantum output distributions. This is **not** implied by either (L) or (Pr), and it is needed for non-unique search (Principle U in [RationalTensorIsomorphism.md](RationalTensorIsomorphism.md)).

**Headline.** P = BQP barely moves the portfolio. It collapses only the hardness of local arithmetic data (quadratic residuosity, factoring, norm equations, class groups) and the normalised $1/\mathrm{poly}$-gap versions of problems. GI-type layers survive, because GI is not known to be in $\mathsf{BQP}$. GCT multiplicity windows are invisible to the known quantum estimators.

**Precision rule.** The same problem lands in three different places according to its precision:
- **exact** equality versions are $\mathsf{C_=P}$-type (or #P-type) and stay out of reach unless $\mathsf P=\mathsf{PP}$;
- **normalised $1/\mathrm{poly}$** versions collapse under the promise version (Pr);
- **operator-norm** versions are QMA-type and survive.

## Manuscripts

| Manuscript | Contents |
| --- | --- |
| [ClassTwoCounting.md](ClassTwoCounting.md) | Counting homomorphisms from closed 3-manifold groups into class-2 groups; AJKR-scale approximation of Dijkgraaf–Witten invariants; lens-space mapping complexity; a withdrawn Hopf-factorisation claim. |
| [RationalTensorIsomorphism.md](RationalTensorIsomorphism.md) | Rational semisimple tensor isomorphism; quadratic-residuosity hardness of fixed-format rational TI; Principle U; canonical forms for ideal classes; an open gap list. |
| [Multiplicities.md](Multiplicities.md) | Invisibility of GCT windows to quantum estimators; the maximal two-row plethysm; the square-rectangle Kronecker window; a rounding lemma. |
| [UnbiasednessAndLU.md](UnbiasednessAndLU.md) | The precision ladder for certifying unbiased measurements; LU-equivalence across access models; Bell-table certification. |

## Results

| Result | Hypothesis | Status | Link |
| --- | --- | --- | --- |
| Closed 3-manifold Hom-counting into every nonabelian class-2 group is #P-hard, already on torsion-free $H_1$, with the exact identity $\#\mathrm{Hom}(\pi_1M_\Gamma,D_8)=2^{4\lvert E\rvert-3}Z_{\mathrm{Potts}}(8,4)$; multiplicative approximation is #BIS-hard (relates to result #8) | none | Independently audited: correct; headline known (Galindo); elementary proof and #BIS-hardness new | [ClassTwoCounting.md §1–2](ClassTwoCounting.md) |
| Rational semisimple TI: decision in $\mathsf P$, while search is the explicit isomorphism problem for central simple algebras, which is open (result #15) | (L); GRH assumptions for prescribed determinants | SOUND, given the cited algorithms | [RationalTensorIsomorphism.md §3](RationalTensorIsomorphism.md) |
| Unbiasedness precision ladder: DQC1 / coQMA / $\mathsf{C_=P}$. Result #7 lowers exact certification from PSPACE to $\mathsf{C_=P}$ (results #7, #16) | (Pr) | SOUND | [UnbiasednessAndLU.md §1](UnbiasednessAndLU.md) |
| Maximal two-row plethysm $M_2(n)\sim\frac{3\sqrt2}{\pi\sqrt e}4^nn^{-7/2}$, maximisers one standard deviation below the centre (results #28, #29) | none | Independently audited: correct; known in substance (Melczer–Panova–Pemantle); explicit constant and maximiser location ours | [Multiplicities.md §2](Multiplicities.md) |
| Padded-permanent GCT windows have weight $\exp(-\Omega(dn))$ under every dimension-normalised quantum estimator | (Pr), even (S) | SOUND | [Multiplicities.md §1](Multiplicities.md) |
| Fixed-format rational TI decision is QR-hard | DGRH assumed; in $\mathsf P$ under (L) | SOUND; C++ check 4714/4714 | [RationalTensorIsomorphism.md §2](RationalTensorIsomorphism.md) |
| LU-equivalence of circuit states: PromiseBQP-complete with one small party; QSZK-hard with two large parties | (Pr) | SOUND; QSZK membership OPEN | [UnbiasednessAndLU.md §2](UnbiasednessAndLU.md) |
| Lens-space homotopy equivalence is QR-hard, and in $\mathsf P$ under (L) (contrast with result #21) | (L) | SOUND; classical inputs cited from memory | [ClassTwoCounting.md §5](ClassTwoCounting.md) |
| AJKR-scale Dijkgraaf–Witten approximation is classical for every finite group and 3-cocycle | none; (Pr) derandomises | SOUND; likely folklore | [ClassTwoCounting.md §4](ClassTwoCounting.md) |
| Exact multiplicities from (L) alone where the additive error is below the integer spacing | (L) | SOUND | [Multiplicities.md §4](Multiplicities.md) |

**Status.** Written proofs, not independently audited, with two exceptions. Independent audits are complete for two items: the class-2 counting dichotomy is correct, but its headline is known (Galindo, arXiv:2605.06984); the elementary proof and the #BIS-hardness are new. The two-row plethysm asymptotic is correct but known in substance (Melczer–Panova–Pemantle, arXiv:1805.08375). Novelty checks for the other items were one or two searches each.

**Assumptions.** Where results use GRH for Dirichlet $L$-functions (DGRH) or for Dedekind zeta functions (ERH), these are stated as assumptions at each use. Lower bounds such as VP ≠ VNP or a cubic bound on the border determinantal complexity of the permanent are neither used nor contradicted; the manuscripts explain why the quantum estimators cannot bear on them.

**Corrections.** The Kronecker-coefficient paper of Bravyi–Chowdhury–Gosset–Havlíček–Zhu is arXiv:2302.11454 (not 2307.07454). An earlier claim about Hopf factorisation levels in dimension six was withdrawn: in the honest topological input model, distortion makes the parameters unary ([ClassTwoCounting.md](ClassTwoCounting.md)).

**Checks.** C++ computations were used only as checks: graph and group cases for the 3-manifold counting identities (7/7 and 9/9, and an independent 26/26 including a disconnected graph); 4714 quadratic-residuosity instances; exact two-row and rectangular Kronecker values; and simulations of the anticommutation and identity gadgets. Details and counts are in each manuscript.

## Open questions and gaps

1. **Class-2 counting, effectivity (G1).** Closed modulo Kirby–Melvin (arXiv:math/0410358) and Delaney–Maria–Samperton (arXiv:2311.08514, Appendix C).
2. **Hyperbolic version of the class-2 hardness.** Needs polynomial-time effectivity of Ruberman's homology cobordism (GAP).
3. **#BIS-hardness (A'').** Relies on Goldberg–Jerrum (cited from memory, not re-checked).
4. **AJKR-scale estimation.** Conjecture: in $\mathsf{BPP}$ exactly for weakly integral categories (OPEN).
5. **Lens-space analogue in dimension 7.** QR-hardness for 2-connected 7-manifolds with $H^4=\mathbb Z/N$ (GAP).
6. **Character-variety point counts.** Fixed 3-manifold, varying $q$ in binary (OPEN).
7. **Explicit isomorphism problem.** No quantum polynomial-time algorithm is known (OPEN).
8. **Prescribed determinants with distinct centres.** Gaps G-a (realisable Frobenius types), G-b (polynomial-size primes realising them), G-c (polynomially many generating types).
9. **Fixed-format rational TI in $\mathsf P$ under (L), assuming ERH (C1).** Gaps C1-a (effective Levi decomposition and maximal tori), C1-b (reduction of the torsor class), C1-c (Galois cohomology and Ш of tori from S-units), C1-d (rational points on the torsor).
10. **Canonical forms for non-maximal orders.** Picard groups (GAP).
11. **Square-rectangle Kronecker window (Theorem B).** Prove $\sum_{\sigma\neq e}(\chi_R(\sigma)/d_R)^4\le e^{o(m)}$; open range $N^{2/3}\lesssim\lvert\sigma\rvert\le N-1$ (GAP).
12. **Theorem W scope.** Estimators not normalised by the ambient isotypic dimension are not excluded.
13. **Does (Pr) imply #BQP = #P?** (OPEN.)
14. **Unrestricted plethysm window.** Does some $\lambda$ have weight $\ge1/\mathrm{poly}$? (OPEN.)
15. **NORM-UM hardness for each fixed $n>2$** (OPEN).
16. **APPROX-UM membership for general $n$.** Coefficient bookkeeping unwritten (GAP).
17. **Robust identity (1) of result #7** without exact lower orders (OPEN).
18. **QSZK membership of bipartite circuit LU with two large parties** (OPEN; PSPACE upper bound).
19. **$\mathsf{C_=P}$ membership of exact circuit LU** (OPEN; $\mathsf{C_=P}$-hard, in PSPACE).
20. **$\mathsf{C_=P}$-hardness of exact Bell-table certification on the support** (GAP).
21. **Pseudorandom states with P = BQP relative to an oracle.** Conditional on the Aaronson–Ambainis conjecture; promise version unchecked (GAP).

## Credits and prior work

- E. Samperton, M. Weiß, [arXiv:2602.02885](https://arxiv.org/abs/2602.02885): the class-2 and $D_8$ counting questions, and Theorem 2 for bounded $H^2$.
- C. Galindo, *A complexity dichotomy for quantum invariants of 3-manifolds*, [arXiv:2605.06984](https://arxiv.org/abs/2605.06984), Theorem 1.2: implies #P-hardness for every nonabelian finite group.
- C. Delaney, C. Maria, E. Samperton, [arXiv:2311.08514](https://arxiv.org/abs/2311.08514); R. Kirby, P. Melvin, [arXiv:math/0410358](https://arxiv.org/abs/math/0410358).
- G. Kuperberg, E. Samperton, [arXiv:1707.03811](https://arxiv.org/abs/1707.03811).
- D. Aharonov, V. Jones, Z. Landau, [arXiv:quant-ph/0511096](https://arxiv.org/abs/quant-ph/0511096); G. Alagic, S. Jordan, R. König, B. Reichardt, [arXiv:1003.0923](https://arxiv.org/abs/1003.0923).
- A. Bulatov, M. Grohe, *The complexity of partition functions*, TCS 348 (2005) (cited from memory, not re-checked).
- F. Jaeger, D. Vertigan, D. Welsh, *On the computational complexity of the Jones and Tutte polynomials* (1990) (cited from memory, not re-checked).
- S. Bravyi, A. Chowdhury, D. Gosset, V. Havlíček, G. Zhu, *Quantum complexity of the Kronecker coefficients*, [arXiv:2302.11454](https://arxiv.org/abs/2302.11454).
- M. Christandl, A. Harrow, G. Panova, P. Posta, M. Walter, *Plethysm is in #BQP*, [arXiv:2602.08441](https://arxiv.org/abs/2602.08441).
- C. Ikenmeyer, S. Subramanian, [arXiv:2307.02389](https://arxiv.org/abs/2307.02389).
- M. Larocca, V. Havlíček, [arXiv:2407.17649](https://arxiv.org/abs/2407.17649).
- I. Pak, G. Panova: the two-row rectangular Kronecker identity, as stated in G. Panova, [arXiv:2305.02553](https://arxiv.org/abs/2305.02553), §6.3, which also identifies result #28 with the length-two case of result #29.
- S. Melczer, G. Panova, R. Pemantle, [arXiv:1805.08375](https://arxiv.org/abs/1805.08375), Corollary 6.
- G. Ivanyos, L. Rónyai, J. Schicho, [arXiv:1106.6191](https://arxiv.org/abs/1106.6191).
- W. Kretschmer, [arXiv:2103.09320](https://arxiv.org/abs/2103.09320).

Further references, and the inputs cited from memory, are listed in each manuscript.
