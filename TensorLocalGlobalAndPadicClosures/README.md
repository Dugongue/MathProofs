# Local–global failures for tensors, p-adic closures, and analytic-rank oscillation

Four notes that combine highly ranked results in this repository with the textbook *Arithmetic Tensor Geometry Done Right* (a guide to OpenAI's November–December 2026 arithmetic tensor geometry preprints). They follow the earlier package ArithmeticTensorGeometrySharpConstantsAndDecidability and do not repeat it.

**Status:** informal, for review. Not independently audited. Computation is used only as a sanity check (C++ programs beside the notes) and no proof depends on it.

## Results

| Note | Main result | Status |
| :--- | :--- | :--- |
| [LocalGlobalFailureForTensorRankAndBorderRank](LocalGlobalFailureForTensorRankAndBorderRank.md) | An integer 4×4×8 tensor built from the Lind–Reichardt curve has rank = border rank = 9 over Q, but 8 over R, every Q_p, Q(√2) and the adeles. The Hasse defect is unbounded under direct sums. An oracle for "rank over Q ≤ 8" on Z⁴⊗Z⁴⊗Z⁸ computes the Mordell–Weil rank and Sha[2] of every elliptic curve over Q. The Hasse principle holds for 2×b×c pencils. | Proved. Unbounded defect uses the repository note IntegralRankAdditivity, transferred from Z to Q without re-checking every lemma. 2-descent and the Grigoriev–JáJá rank formula are cited. |
| [PadicClosuresOfTorusSubgroupsAndNoncommutativeRank](PadicClosuresOfTorusSubgroupsAndNoncommutativeRank.md) | For every torus over Q and finitely generated Γ: ⌈d/2⌉ ≤ dim Γ̄ ≤ d, where d is Poonen's predicted dimension, and 1/2 is sharp (quantitative answer to Poonen's Question 3.3). d is the noncommutative rank of an explicit rational matrix space, so it is computable (Q6.1). Q6.2 has a positive answer for commutative linear groups, and Q6.3 is answered by a place-wise invariant. | Proved. Cites the p-adic Waldschmidt–Masser theorem (Dasgupta, arXiv 2303.02037) and Cohn / Fortin–Reutenauer. Under [LG] Thm 1.1: dim Γ̄ equals the commutative rank, and the complexity classification (Edmonds' problem, SDIT) follows. |
| [OscillationPatternsOfAnalyticRank](OscillationPatternsOfAnalyticRank.md) | Along F_{q^m}, analytic rank of every 3-tensor is g(gcd(m,N)) + O(1/m), with g antitone and g(N) the geometric rank. Every such pattern occurs up to translation, in every order ≥ 3. This answers which oscillation patterns occur after Tanaka's refutation of the Chen–Ye limit theorem, and closes open question 4 of AnalyticRankOfBilinearMaps. | Proved. The exact realizable set (without translation) is open. |
| [HassePrincipleForTensorPencils](HassePrincipleForTensorPencils.md) | x·I − y·C_b for t⁸ − 68 and t⁸ − 1088 are isomorphic over R, every Q_p, Z_p (p odd) and F_p, but not over Q. This is the first Hasse failure for rational tensor isomorphism with a side of length 2. Hasse holds for 2×m×n when min(m,n) ≤ 3. | Proved. The cases 4 ≤ min(m,n) ≤ 7 are open. |

## Open questions

- Is the factor 2 in the p-adic closure bound attained exactly? Under [LG], this asks whether some rational matrix space has noncommutative rank twice its commutative rank.
- Exact threshold for the Hasse principle in 2×m×n tensor isomorphism (conjecturally 8).
- Smallest format with a Hasse failure for tensor rank over Q. Is the gap ever above 1 for a single tensor?
- Exact set of analytic-rank oscillation profiles without translation.

## Credits

Textbook: *Arithmetic Tensor Geometry Done Right*. Preprints labelled [LG] etc. are OpenAI's announced 2026 results. The textbook does not certify them, and statements using them are marked conditional. Other inputs: Poonen's paper on p-adic closures; Dasgupta (arXiv 2303.02037); Lind and Reichardt; Tanaka; Chen–Ye; Grunwald–Wang; Klein's classification as in Beauville.
