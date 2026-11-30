# Higher-order unbiased measurements and sharp compatibility regions

Research package responding to open directions in [Designolle and Farkas, *k-fold unbiased measurements and maximal incompatibility*](https://arxiv.org/html/2609.20728v1), and to [Designolle's universal parent program](https://arxiv.org/html/2509.10381).

## Start here

**The missing equivalence holds at every order.** A new weighted determinant identity isolates the first possible algebraic defect. Its mean squared Hilbert–Schmidt norm is an exact excess in the corresponding even trace moment. Induction proves that spectral $k$-fold unbiasedness forces every algebraic relation and every lower-order subtuple to be unbiased. [Proof](SpectralHeredity.md)

**The relations are observable in a Bell experiment.** An explicit correlation using auxiliary spectral questions certifies all anchored relations on the support of the unknown state. The proof gives a dimension-independent state-norm error bound and the four-outcome Hadamard–Clifford triple gives a Schmidt-rank-8 witness. [Proof](BellRelations.md)

## Results

| # | Area | Result and mathematical relevance | Proof |
|---|---|---|---|
| 1 | Operator algebra | **Spectral and algebraic $k$-UMs coincide** for all $k,n$ and finite positive common rank. The even trace moments already suffice, and the first possible defect is explicitly a sum of squares. This resolves the equivalence question in §VI. | [Spectral heredity](SpectralHeredity.md) |
| 2 | Quantum certification | **Bipartite certification of all anchored relations**, with robustness $O_{k,n}(\epsilon^{1/4})$ in the state norm. The dimension-8 four-outcome triple attains the certified Schmidt-rank lower bound. This addresses the relation-certification question in §VI with additional spectral questions. | [Bell correlations](BellRelations.md) |
| 3 | Measurement constructions | **Every 3-UM completion of a prescribed real Hadamard pair is classified by columnwise Clifford relations.** The possible outcome ranks are exactly the positive multiples of $2^{\lfloor(n-1)/2\rfloor}$. The classification covers arbitrary completing measurements. | [Hadamard completions](RealHadamardCompletions.md) |
| 4 | Measurement constructions | **Full four-fold unbiasedness is impossible through the prescribed order-four real pair at rank two.** All third settings through this pair are described explicitly by orthogonal quaternion frames. This settles an existence case at the smallest nonbinary Hadamard–Clifford parameters. | [Order-four classification](RealHadamardCompletions.md) |
| 5 | Measurement constructions | **Exactly four settings are possible if every triple must be unbiased**, through that same rank-two real pair. A criterion in real quaternion bases gives the exact pairs of completions. Designolle and Farkas supply four-setting examples. The new result proves maximality in the class. | [Triplewise maximum](TripleWiseMaximum.md) |
| 6 | Spectral optimization | **Sharp weighted selected-sum comparison under $(k-2)$-fold subtuple unbiasedness**, with equality precisely at full $k$-fold unbiasedness. In particular this reaches five settings from only triple unbiasedness. This is a structured extension of the arbitrary-rank question after Theorem 9. | [Selected-sum bounds, §A](SelectedSumBounds.md) |
| 7 | Spectral optimization | **Exact weighted selected-sum minimum with any number of binary settings and one arbitrary outcome count**, with a complete equality criterion and dimension-independent trace stability. Clifford refinements attain it with all outcomes nonzero. | [Selected-sum bounds, §B](SelectedSumBounds.md) |
| 8 | Spectral optimization | **Uniform positive ternary gaps for three and four settings.** Even along sequences of ambient dimensions and arbitrary outcome ranks, the selected-sum optimum stays strictly above the corresponding root $\lambda_{k,3}$. The four-setting argument also gives a general quantitative rigidity estimate. | [Selected-sum bounds, §C](SelectedSumBounds.md) |
| 9 | Quantum compatibility | **Exact universal generalized-noise region for binary measurements and one arbitrary measurement.** The positive parts of $2\eta-1$ form a Euclidean unit ball, independently of the remaining measurement's outcome count. An explicit sandwich parent gives the universal guarantee and a single Clifford refinement proves sharpness. | [Mixed-outcome compatibility](HybridCompatibility.md) |
| 10 | Quantum compatibility | **Exact independent-setting generalized, random, and depolarizing noise regions for all algebraic $k$-UMs.** A single weighted polynomial gives all supporting hyperplanes, and the top eigenspaces give optimal parents in each direction. This extends the equal-noise fixed-tuple theorem. | [Anisotropic robustness, §1](AnisotropicRobustnessAndStability.md) |
| 11 | Quantum compatibility | **Dimension-free linear stability of the three noise thresholds.** Small operator-norm algebraic defects give an explicit true white-noise parent with only linear loss. Every positive spectral cluster also has its exact rank and linear location error. | [Anisotropic robustness, §§2–3](AnisotropicRobustnessAndStability.md) |
| 12 | Quantum compatibility | **Exact jointly measurable noise for algebraic $k$-UMs**, including an independent-setting criterion from the signed score body. For uniform noise the visibility is $(\lambda_+-\lambda_-)/(k-\lambda_-)$. Top and bottom parents make the earlier upper bound tight throughout the family. | [Compatible noise](CompatibleNoiseAndScores.md) |
| 13 | Quantum compatibility | **Exact universal jointly measurable noise region for all binary POVMs**, with independently variable settings. In the equal-visibility case the exact universal guarantee is $2/(1+\sqrt k)$. This builds on the known white-noise Euclidean ball. | [Binary compatible noise](BinaryCompatibleNoiseUniversality.md) |
| 14 | Measurement constructions | **Exactly which amplified scalar complex Hadamard pairs of order four can be completed.** The scalar matrix must be equivalent to the real Sylvester matrix and the rank must be even. This covers all complex scalar pairs and arbitrary third measurements. | [Complex Hadamard criterion](ComplexHadamardCompletions.md) |
| 15 | Measurement constructions | **Continuous families of inequivalent 3-UMs at the original Clifford rank**, for every real Hadamard order. At four outcomes an explicit triple has only one scalar pair, distinguishing it from the original Theorem 7 construction. | [Continuous deformations](CliffordDeformations.md) |

## Earlier results that make the package stronger

- **Unrestricted four-setting selected-sum bound and three-setting rigidity.** The previous Lean project checks both roots for arbitrary outcome ranks. [Pinned project and build](https://github.com/Dugongue/FourProjectiveMeasurements/tree/cdaa832b29e345499cd8d8acacae806c1a42a562)
- **Conjecture 10 at $(k,n)=(3,4)$.** The earlier computed exact level-three certificate proves that the universal optimum is $(1+\cos(\pi/9))/3$. Its proof includes arbitrary finite-dimensional POVMs and attains equality at the authors' rank-two example. [Proof and certificate](PriorSharpTriple/README.txt)
- **Algebraic-to-spectral implication and equal-weight maximal-eigenspace parent.** The prior all-order results motivate the new converse, unequal weights and signed-score extensions. The forward proof is restated for completeness in [Spectral heredity](SpectralHeredity.md).

## Scope and verification

The new full theorems are written mathematical proofs reviewed within this research run. They await external review and end-to-end Lean formalization. The earlier four-setting bound and rigidity are Lean-verified. The prior sharp triple certificate has exact machine replay and is outside the count of new results. A separate arithmetic check reproduces 960 exact dyadic weighted-resolvent identities and 504 exact rational calibration identities. These are regression checks. [Reproduce](check_primal_identities.py)

The arbitrary-rank selected-sum question for unrestricted $k\ge5$, the general hierarchy convergence of Conjecture 10, and existence of a genuinely nonbinary full $k$-UM for $k\ge4$ remain open here.

## Attribution

The underlying notions, universal polynomial, original constructions, fixed-triple bounds and research questions are due to Sébastien Designolle and Máté Farkas. The universal SOS hierarchy is Designolle's. The jointly measurable noise model and earlier spectral upper bounds are due to Designolle, Farkas and Kaniewski. [Higher-order measurements](https://arxiv.org/html/2609.20728v1) · [SOS hierarchy](https://arxiv.org/html/2509.10381) · [Noise models](https://arxiv.org/html/1906.00448)

These proofs were developed with AI assistance and have not been externally peer reviewed.
