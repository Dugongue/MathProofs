# Unsolved Science crossovers

Four research lanes combined concrete records from the December 1 snapshot of Unsolved Science with methods from the MathProofs portfolio. Each row states a proved outcome. The proofs are written arguments. The replay scripts independently check finite algebra, integer matrices, or code witnesses where indicated. [Pinned Unsolved Science repository](https://github.com/Okidoki9903/unsolved-science/tree/3924a870f2e90afc335a10e943d37cfaca94fcdc)

| Result | Scope and verification |
| --- | --- |
| 1. Many inequivalent matrix multiplication schemes at Strassen's multiplication count | At each size $4^k$, explicit length-$49^k$ integral schemes remain inequivalent over every nonzero commutative ring. Written proof with exact seed replay. [Proof](tensor/BranchwiseMatrixMultiplication.md) |
| 2. Large families with all single-term ranks and cycle spectra fixed | Pair traces recover independent projective conjugations up to finitely many choices. An explicit length-343 subfamily has an exact quartic separator. Written proof with exact seed, span, and trace replay. [Proof](tensor/BranchwiseMatrixMultiplication.md) |
| 3. Low-incidence expurgation of a bicycle code | Exact $[[72,4,8]]$ subcode of the pinned 72-qubit code, with check weight 6 and column weight at most 4 per sector. Includes a general sufficient condition for expurgation. Written proof and exhaustive short-error replay. [Proof](quantum/QuantumTransfers.md) |
| 4. Surface-code covers of exact distance 9 and 10 | Explicit weight-five seed refinements and families of regular abelian covers at every positive multiple of the seed sizes. Written proof and exhaustive base-cycle replay. [Proof](quantum/QuantumTransfers.md) |
| 5. Weighted Aztec Smith forms | Classifies the Smith form for every integral $2\times2$ coefficient matrix, including singular matrices, and gives the forms for odd all-ones perturbations of the even-order Aztec matrix. Written proof with independent determinant and prime-power checks. [Proof](combinatorics/AztecSmith.md) |
| 6. Optimal worst-entry average mixing on Laplacian stars | Exact optimum over all random-time laws and complete uniform-mixing classification for graphs with one Laplacian eigenvalue at least the average degree. Written proof. [Proof](combinatorics/StarMixing.md) |
| 7. Rank-one moduli components on the split quadric | An exact congruence and interval formula gives every component and its dimension for every polarization and Hilbert polynomial. Written proof. [Proof](moduli/PROOF.md) |
| 8. One finite-field count recovers the moduli dimension spectrum | At any prime power, the count determines the full geometric dimension multiset, even without the polarization or Hilbert polynomial. Written proof. [Proof](moduli/PROOF.md) |

The matrix multiplication results use the submitted Winograd and integral repair data. The quantum results use the submitted Bravyi code matrices and the published voltage cover. The Aztec result starts from the submitted inverse-sum theorem, the star result from the submitted Laplacian classification, and the moduli results from the submitted FORM-21049 component-switch audit. The linked proofs identify the portfolio methods and primary literature used in the transfers.

The moduli paper includes [four arithmetic lemmas in Lean](moduli/ModuliArithmetic.lean), replayed with Lean 4.33.0 and only `propext`, `Classical.choice`, and `Quot.sound`. The geometric inputs and the other results retain their written-proof scope. Priority and any upstream milestone credit remain open.
