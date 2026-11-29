# Left to Solve crossovers

Seven proof developments connect published Left to Solve formalizations with matrix completion, cellular automata, tensor isomorphism and XOR circuits.

| Result | Proof | Lean verification scope |
| --- | --- | --- |
| Sparse rank-two completion has a sharp degree threshold. With planar incidence and matching ones, feasibility is NP-complete over the two-element field and equivalent to a connectivity test over fields of size at least three. | [Sparse rank-two completion](SparseRankTwo.md) | The field-uniform equivalence between bracket factors and projective labels is in [Lean](SparseRankTwo.lean). |
| Anchored rank-two completion schemes recover chromatic polynomials and give exact finite local-ring lifting counts, even for subcubic incidence. | [Chromatic completion schemes](RankTwoChromaticSchemes.md) | [Lean](RankTwoChromaticCertificate.lean) checks the edge and anchor identities and a six-color certificate for the triangular-prism example. |
| Binary rank-two universality survives a bound of four prescribed entries per row and column. Keeping the anchor gives exact stabilization of the pruned solution scheme. | [Degree-four sparsification](RankTwoDegreeFour.md) | [Lean](RankTwoCopy.lean) checks the copy gadget over every commutative ring. |
| Preinjectivity, surjectivity and injectivity of full-shift group cellular automata have deterministic polynomial bit-time tests in the stated input model, with sharp support-diameter bounds for finite witnesses. | [Group cellular automata](GroupCARankCertificates.md) | [Lean](CentralKernel.lean) checks the central-kernel lemma. |
| Finite periodic Laurent kernels approximate generic nullity with sharp error at most the degree of a maximal minor divided by the period, including periods divisible by the characteristic. | [Reduced periods](PeriodicLaurentRank.md) and [all periods](PeriodicLaurentRankAllPeriods.md) | Written proofs. |
| For rational real tensors admitting simultaneous two-sided diagonalization, orthogonal and unitary orbit equivalence coincide and are polynomial-time equivalent to graph isomorphism. The unitary result also covers the stated complex Gram support promise. | [Diagonal-slice tensor isomorphism](DiagonalSliceGraphIsomorphism.md) and [exact rational-input recognition](DiagonalSliceExactBitAppendix.md) | Written proofs. |
| Symmetric invertible binary circulants have an unrestricted XOR lower bound of order $n\sqrt{\log n}$ on an explicit infinite sequence of sizes, conditional on the batched finite Fourier theorem. | [Binary circulant Fourier transfer](BinaryCirculantFourier.md) | Conditional written proof with exact finite controls. |

The Lean companions were checked with Lean 4.33.0 and Mathlib 4.33.0. Each paper gives the scope of its written arguments and credits the mathematical and formal sources it uses. Priority for the crossover results is provisional.
