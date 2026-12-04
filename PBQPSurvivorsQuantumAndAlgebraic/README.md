# What survives P = BQP, or what P = BQP settles, in quantum dynamics and algebra

Suppose $\mathsf P=\mathsf{BQP}$. This package collects results that **survive** that hypothesis (hardness that no collapse of BQP removes) or that the hypothesis **settles** (problems that become classical, or whose open status reduces to a single precise gap), in four areas: quadratic bosonic dynamics, positive tensor networks, quantum cryptography, and computational group theory.

Several results need no hypothesis at all. The two headline ones are:
- the complexity of quadratic bosonic dynamics (Zschetzsche–Mansuroglu–Schuch arXiv 2603.26561, Problem 1) is governed by transient growth $G$, not spectral stability: it is in $\mathsf{BQTIME}(\mathrm{poly}\cdot G^{O(1)})$ and $\mathsf{PostBQP}_{G^{-\Theta(1)}}$-hard, and spectrally stable chains at Krein collisions already reach PP;
- Landau's question on positive tensor networks (arXiv:2410.05414) has a negative answer to "is there room for quantum advantage?": at 2-norm precision the problem is BPP-complete. The method is known in substance from Stroeks–Helsen–Terhal (arXiv:2204.01113).

P = BQP enters in three forms, kept apart throughout:
- **(L)** $\mathsf P=\mathsf{BQP}$ for languages;
- **(Pr)** $\mathsf{PromiseP}=\mathsf{PromiseBQP}$ (and its weaker form (Pr′) $\mathsf{PromiseBPP}=\mathsf{PromiseBQP}$);
- **(S)** every quantum polynomial-time sampler can be classically sampled.

## Manuscripts

| Manuscript | Contents |
| --- | --- |
| [BosonicDynamics.md](BosonicDynamics.md) | Growth sandwich for ZMS Problem 1 (Theorem I′) with two witnesses; Type-I metastable amplifying chains at Krein collisions reach PP; the Bloch reading; characterisation of bounded growth (Theorem K); positive-cone no-go (Theorem N); the precision convention (Theorem P, corrected); a withdrawn sign trichotomy. |
| [PositiveTensorNetworks.md](PositiveTensorNetworks.md) | Positive tensor networks at 2-norm precision are BPP-complete (Theorem 1); gauge-optimal precision and gauge-removable signs; Waite's guided stoquastic problem at bounded relative frustration (Theorem 3); the relativised side; the full sign × precision table with its status under P = BQP; earlier $\mathsf{BQP}\cap\mathsf{SBP}$ bounds; a Berry-phase rescaling (Theorem R). |
| [OneWayPuzzles.md](OneWayPuzzles.md) | Under $\mathsf{PromiseBPP}=\mathsf{PromiseBQP}$, a quantum sampling advantage implies one-way puzzles, quantum commitments and EFI; IV-PoQ ⇔ one-way puzzles; a worst-case version from $\mathsf{SampBQP}\ne\mathsf{SampBPP}$ (Theorem T). |
| [GroupsAndDerandomisation.md](GroupsAndDerandomisation.md) | Minimum generating sets of matrix groups in FP under P = BQP (Theorem M), answering Menegazzo's Problem 1 for linear groups relative to factoring and DLOG oracles; a status map of the Polymath4 prime-generation question under P = BQP. |

## Results

| Result | Hypothesis | Status | Link |
| --- | --- | --- | --- |
| **Theorem I′ (growth sandwich).** ZMS Problem 1 restricted to growth $G\le g$ is in $\mathsf{BQTIME}(\mathrm{poly}\cdot g^{3R})$ and is $\mathsf{PostBQP}_{\mathrm{poly}\cdot g^{-2}}$-hard; witnesses: a Hatano–Nelson shear clock and a band-touching clock. $g=\mathrm{poly}$: BQP-complete; $g=2^{\mathrm{poly}}$: PP-complete; quasi-polynomial $g$: intermediate under stated fine-grained assumptions | none; PromiseP at $g=\mathrm{poly}$ under (Pr) | Independently audited once; the upper-bound technique and band-touching clock were also checked in a separate audit of an earlier formulation. Upper half: Krovi's technique | [§2](BosonicDynamics.md#2-the-growth-sandwich) |
| **Type-I metastable chains.** Diagonalisable, purely imaginary spectrum, bounded for all times, all eigenvalues at Krein collisions, yet Problem 1 on them is PP-complete (Turing) | none | Independently audited once. Witness is the bosonic Kitaev chain of McDonald–Pereg-Barnea–Clerk | [§3](BosonicDynamics.md#3-type-i-metastable-amplifying-chains-at-krein-collisions-reach-pp) |
| Bloch reading: positive Krein gap on the Brillouin zone gives $G=O(1)$, hence BQP | none | Written proof (sketch), not independently audited; Krein collisions on the zone are a gap | [§4](BosonicDynamics.md#4-the-bloch-reading-written-proof-sketch-not-independently-audited) |
| **Theorem K.** Bounded growth $\Leftrightarrow$ Bogoliubov-diagonalisable with condition number $\le g^4$; finite-horizon Lyapunov characterisation | none | Independently audited once; core known (Sz.-Nagy; Lyapunov renorming) | [§5](BosonicDynamics.md#5-characterisation-of-bounded-growth-theorem-k) |
| **Theorem N.** Orthant-preserving symplectic flows with $A\ne0$ are never positive semidefinite and, with free inputs, are coC=P-hard | none | Independently audited once; holds for $A\ne0$ only, and for the orthant cone only | [§6](BosonicDynamics.md#6-positive-cone-no-go-theorem-n) |
| **Theorem P.** In the literal absolute-threshold convention, sign-free shear dynamics is PP-hard by one Karp query; the convention is degenerate | none | Independently audited once; thresholds corrected; one consequence withdrawn | [§7](BosonicDynamics.md#7-the-precision-convention-theorem-p-as-corrected) |
| **Theorem 1.** Positive tensor networks at Arad–Landau 2-norm precision are BPP-complete; also at gauge-optimal precision; signed networks with gauge-removable signs are in BPP | none | Written proof, not independently audited; known in substance (Stroeks–Helsen–Terhal, Lemma 2.3 / B.1) | [§2](PositiveTensorNetworks.md#2-theorem-1-pos-tn-2-is-bpp-complete) |
| **Theorem 3.** Waite's guided stoquastic problem is in BPP at relative frustration $\kappa=O(1)$; BPP-complete on Waite's own 6-local family | none | Written proof, not independently audited | [§3](PositiveTensorNetworks.md#3-theorem-3-waites-guided-stoquastic-problem-at-small-relative-frustration) |
| Sign × precision table: under (Pr) the whole additive-error block and Waite's problem become PromiseP; the postselected, multiplicative and exact rows survive with NP, PP and #P barriers | (L) / (Pr) / (S) per cell | Written proof, not independently audited | [§5](PositiveTensorNetworks.md#5-the-sign--precision-table) |
| Guided stoquastic LH in $\mathsf{BQP}\cap\mathsf{SBP}$, so no relativising BQP-hardness | none | Written proof, not independently audited; the positive-network part is superseded by Theorem 1 | [§6](PositiveTensorNetworks.md) |
| **Theorem R.** Guided Berry phase estimation stays BQP-complete at constant gap with polynomial $B_1$ (literal question of Sakamoto–Fujii; the intended question remains open) | none | Written proof, not independently audited | [§7](PositiveTensorNetworks.md#7-theorem-r-berry-phase-at-constant-gap-literal-question-only) |
| **Theorem T.** Quantum advantage sampler ⇒ one-way puzzles ⇒ EFI and commitments; classically secure ⇔ quantum-secure one-way puzzles; IV-PoQ ⇔ one-way puzzles. Worst case: $\mathsf{SampBQP}\ne\mathsf{SampBPP}$ ⇒ $\mathsf{PromiseBQP}\ne\mathsf{PromiseBPP}$ or auxiliary-input distributional one-way puzzles | (Pr′); parts unconditional | Written proof, not independently audited; gaps GAP-u (uniform adversaries) and GAP-ai (auxiliary-input amplification) | [§3](OneWayPuzzles.md#3-theorem-t1-average-case), [§4](OneWayPuzzles.md#4-theorem-t2-worst-case) |
| **Theorem M.** $d(G)$ and a minimum generating set of $G\le GL(n,q)$ ($q$ odd, or even without exceptional factors): Monte Carlo polynomial time with factoring and DLOG oracles; $d(G)\in\mathsf{FP}$ under (L), a minimum generating set in FP under (Pr) | none / (L) / (Pr) | Written proof, not independently audited; depends on the Babai–Beals–Seress 2009 extended abstract | [§4](GroupsAndDerandomisation.md#4-algorithm-and-proof-of-theorem-m) |
| Polymath4 status map: under (L), FP primes ⇔ bounded-error quantum pseudodeterministic primes; the CLORS route stops at one tally promise problem | (L) / (Pr) | Written status map, not independently audited; headline open | [§5](GroupsAndDerandomisation.md#5-derandomisation-and-the-polymath4-question-status-map) |

**Status.** The bosonic results carry the strongest status. Theorem I′, the Type-I metastable chain theorem and Theorem K have each been independently audited once. The audit confirmed the mathematics and reframed the headline: what fails is the per-instance, finite-size reading of the stability remark of Ughrelidze–Flynn–Cobanera–Viola (arXiv:2605.04153). Their own Bloch reading, and the reading that is uniform in system size, both hold. Their remark is a hedged suggestion in the conclusions, not a stated conjecture, and the witness is a Type-I metastable system in the sense of their earlier paper (arXiv:2405.08873). Theorem N and Theorem P have each been independently audited once, with the caveats and the correction stated in the manuscript. An earlier claim, a sign trichotomy for shear dynamics presented as an answer to the ZMS question, was refuted by an independent audit and is withdrawn (BosonicDynamics §8). Every result in the other three manuscripts is a written proof, not independently audited. Theorem 1 on positive tensor networks is known in substance: its estimator is that of Stroeks–Helsen–Terhal (2022), which predates the question but was not connected to it. Theorem M depends on an extended abstract whose full version is, to our knowledge, unpublished.

**Checks.** C++ was used only as a check, never as a proof step. Bosonic dynamics: 176 tests with 0 failures for the growth sandwich and Theorem K, 62 with 0 failures in an independent audit with separate code, 82 with 0 failures for the growth lemma and band-touching clock, 30 of 30 for Theorem N, 169 with 0 failures in a second independent audit, and 108 with 0 failures in the audit of Theorem P and the withdrawn trichotomy. Positive tensor networks: the second-moment bound $\mathbb E[R^2]\le\Delta_2^2$ held in 18 of 18 exact transfer computations.

## Open questions and gaps

1. **Strongly stable bosonic families of mixed signature.** With Krein gap $\ge1/\mathrm{poly}$, is $G\le\mathrm{poly}(h/\Delta_K,T)$? Either answer settles the robust form of the stability remark (OPEN).
2. **Matching exponents** in Theorem I′: $3R$ for the upper bound versus 2 for hardness (OPEN).
3. **A syntactic intermediate bosonic family** other than the Hatano–Nelson one (OPEN); Krein collisions in the Bloch reading (GAP); cones other than the orthant in Theorem N (OPEN).
4. **Waite's conjecture at large relative frustration**, unrelativised; Hastings' start-vertex hardness under explicit guides (OPEN).
5. **Classical sampling** from positive tensor networks at 2-norm precision (OPEN).
6. **Bounded per-site strength** in the Berry-phase question of Sakamoto–Fujii (OPEN).
7. **One-way puzzles:** close GAP-u (uniform-to-uniform amplification at the same security parameter) and GAP-ai (auxiliary-input amplification).
8. **Theorem M:** characteristic 2 with exceptional Lie-type factors (OPEN); a minimum generating set under (L) alone (OPEN); the full version of Babai–Beals–Seress 2009 (GAP-cite).
9. **Prime generation under (L):** derandomise the tally promise problem in the Chen–Tell reconstruction step of CLORS (OPEN).

## Credits and prior work

- M. Zschetzsche, R. Mansuroglu, N. Schuch, [arXiv:2603.26561](https://arxiv.org/abs/2603.26561): Problem 1 and the question on intermediate families.
- Ughrelidze, Flynn, Cobanera, Viola, [arXiv:2605.04153](https://arxiv.org/abs/2605.04153) and [arXiv:2405.08873](https://arxiv.org/abs/2405.08873): dynamical stability, Krein collisions, and Type I metastability with transient amplification from non-normality.
- A. McDonald, T. Pereg-Barnea, A. A. Clerk, [arXiv:1805.12557](https://arxiv.org/abs/1805.12557): the bosonic Kitaev chain, the amplifying witness of the metastable-chain theorem.
- H. Krovi, [arXiv:2202.01054](https://arxiv.org/abs/2202.01054) and [arXiv:2404.07303](https://arxiv.org/abs/2404.07303): the upper half of Theorem I′ and the energy map for positive definite Hamiltonians.
- Barch, Lidar, [arXiv:2506.03435](https://arxiv.org/abs/2506.03435): non-unitary gates and PostBQP, the gate-model form of the lower half.
- Barthe et al., [arXiv:2407.06290](https://arxiv.org/abs/2407.06290): Gaussian circuits on exponentially many modes; squeezing as imaginary time.
- A. Stroeks, J. Helsen, B. Terhal, [arXiv:2204.01113](https://arxiv.org/abs/2204.01113), Lemma 2.3 and Lemma B.1: the estimator behind Theorem 1, known in substance.
- Jiang et al., [arXiv:2410.05414](https://arxiv.org/abs/2410.05414), and Z. Landau, for the question; I. Arad, Z. Landau for the 2-norm normalisation.
- Waite, [arXiv:2509.25829](https://arxiv.org/abs/2509.25829); Hamoudi, Le Borgne, Teganahally Sridhara, [arXiv:2602.23183](https://arxiv.org/abs/2602.23183); Sakamoto, Fujii, [arXiv:2609.37199](https://arxiv.org/abs/2609.37199).
- K.-M. Chung, E. Goldin, M. Gray, [arXiv:2402.17715](https://arxiv.org/abs/2402.17715); D. Khurana, K. Tomer, [arXiv:2409.15248](https://arxiv.org/abs/2409.15248); T. Morimae, Y. Shirakawa, T. Yamakawa, [arXiv:2410.00499](https://arxiv.org/abs/2410.00499); K. Tomer, M. Zhandry, [arXiv:2510.05082](https://arxiv.org/abs/2510.05082); W. Kretschmer, [arXiv:2103.09320](https://arxiv.org/abs/2103.09320).
- Das, Kumar, Samant, Thakkar, [arXiv:2609.40260](https://arxiv.org/abs/2609.40260); D. Holt, G. Tracey, [arXiv:2404.03952](https://arxiv.org/abs/2404.03952); L. Babai, R. Beals, Á. Seress (STOC 2009); B. Das, S. Thakkar, [arXiv:2305.08405](https://arxiv.org/abs/2305.08405) for Menegazzo's Problem 1.
- D.H.J. Polymath, [arXiv:1009.3956](https://arxiv.org/abs/1009.3956); I. Oliveira, R. Santhanam, [arXiv:1612.01817](https://arxiv.org/abs/1612.01817); L. Chen, Z. Lu, I. Oliveira, H. Ren, R. Santhanam, [arXiv:2305.15140](https://arxiv.org/abs/2305.15140); O. Goldreich, ECCC TR10-135.

Further references, and the inputs cited from memory, are listed in each manuscript.
