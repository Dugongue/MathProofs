# Exact deletion tests for 3×3 matrix multiplication

The complex border rank of \(3\times3\) matrix multiplication is known to lie between 17 and 20. Smirnov published an exact Laurent degeneration of length 20. Andreini and coauthors’ finite-parameter experiments give length 19 a tentative priority for future searches. Their study does not report a degeneration with a verified limit at length 19. [Conner, Harper and Landsberg](https://arxiv.org/abs/1911.07981) · [Smirnov, Table 6](https://www.mathnet.ru/links/ce947105ec395002a3a242eefe3cea77/zvmmf9955.pdf#page=13) · [Andreini and coauthors, §6](https://arxiv.org/html/2602.21797v2#S6)

## The exact minimum on Smirnov’s coordinate supports is twenty

Keep only the zero coordinates of each factor in Smirnov’s formula. Allow all other coordinates to be arbitrary functions and allow the support patterns to repeat. Even in this larger family, a valid degeneration needs at least twenty summands over every field. The proof gives a degree-23 polynomial that vanishes on all supported sums of at most nineteen terms and evaluates to \(-1\) at the multiplication tensor. It is the product of the seventeen compulsory coordinates, the two-by-two determinant, and the degree-four separating equation in the proof. Smirnov’s formula attains twenty. [Coordinate-support proof and checker](CoordinateSupportRank.md)

## Every Smirnov term is essential with its other two modes held fixed

Choose any mode, delete any one of the twenty terms, and freely refit all nineteen factors in that mode. The resulting scheme cannot converge to the multiplication tensor. The same obstruction holds if both retained modes vary while keeping each normalized factor’s Taylor coefficients through degree three. The remaining mode can vary arbitrarily, including with poles of any order.

The [proof](FixedPairDeletion.md) computes the limiting spans of the retained pair products. In each of the sixty cases the nineteen-dimensional span misses a direction of the target slice space. A separate check verifies sixty explicit polynomial covectors that annihilate all surviving pairs and separate target slices. [Laurent coefficient data](SmirnovTable6.txt) · [Independent covectors](SmirnovDualCertificates.txt)

## Exact lengths under a matrix-index split

If every summand stays within a single block of a fixed split of one matrix index in one mode, the exact minimum length is 23 for a \(1+2\) split and 27 for a split into three lines. Any length-19 degeneration would need at least four summands that mix the blocks of each fixed \(1+2\) split. [Proof](BlockSupportedDegenerations.md)

## Exact Borel-fixed apolarity searches

At length seventeen, the degree-three pair tests and the partial square test leave precisely 55 pair inverse systems, including all complex parameters. The degree-\((111)\) test leaves 87 ordered triples in 29 cyclic orbits. All 87 force the same degree-\((111)\) space up to cyclic rotation, and none extends to a saturated Borel-fixed apolar ideal with the required Hilbert function. Border apolarity also admits nonsaturated ideals, so this classification leaves the general lower bound at seventeen. [Pair classification](BorelPairClassification.md) · [Triple classification](TripleApolarity.md)

At length nineteen the same pair tests leave 519 fixed points, 85 entire projective-line families, and 10 isolated points in six other families. The verifier computes the generic rank of each weight block from exact rational evaluations. If \(d\) columns of a block depend linearly on the parameter, every minor has degree at most \(d\), so \(d+1\) distinct evaluations determine whether a minor of a given size can be nonzero. Thus the sample maximum of the exact ranks is the generic rank. Replay with `python -B borel_pair_search.py 19 --certify-generic`. [Pair verifier](borel_pair_search.py)

The extent of these results is the stated families of degenerations. The unrestricted complex border rank remains open. The proofs are written arguments with reproducible exact arithmetic checks.
