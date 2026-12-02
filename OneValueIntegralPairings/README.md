# One prescribed value per edge of an integral pairing

On a finite bipartite graph, each vertex carries an unknown integral vector and each edge specifies the entire value of one fixed bilinear pairing on its endpoints. Edge labels are written in binary. Reuse of a vertex means reuse of its vector. There are no additions of observations and no hidden fixed inputs.

## Scalar outputs

For arbitrary integer labels the rational rank of the pairing gives the complete classification.

| Rank | Complexity |
|---|---|
| 0 or 1 | Deterministic polynomial time |
| 2, any positive Smith entries d and dq | NP-complete, with polynomial-bit integral witnesses |
| 3 or greater | Computably enumerable complete |

The rank-two proof keeps track of residues modulo q in the unimodular-group certificate. A four-color gadget supplies hardness with a fixed finite alphabet for every q. On labels drawn only from {0,d}, complexity changes from NP-complete at q=1 to linear time for q>1. On {0,d,−d} the exceptional NP-complete cases are q=1 and q=2. [Full scalar proof](Scalar.md)

There is also an exact Smith-divisibility criterion for when every partial binary instance solvable modulo two is integrally solvable, and a companion result for signed units modulo four. For example, the form with diagonal (1,1,2) is NP-complete for binary labels and computably enumerable complete for unrestricted labels. [Universal parity lifts](Parity.md)

## Two simultaneous outputs

* Every pencil of normal rank at least nine is computably enumerable complete, even for integral lattices coupled across its rational Kronecker blocks. Normal rank is the maximum rank of a rational linear combination of the two forms. Hardness persists on one fixed mask with one varying label. It also persists on variable masks with a fixed finite alphabet. The proof uses a rank-three construction with bounded denominators, chain balancing and a recurrence that realizes multiplication in a quadratic field. [High-rank theorem](HighRank.md)
* If both input ranks are at most two after removing common radicals, every feasible instance has polynomial-bit witnesses. The common-factor and repeated-root cases are in P. Quadratic-field pencils reduce deterministically in polynomial time to integer factorization and lie in NP and coNP. Split coordinate-product lattices are in P. [Binary pencils, with their integral lattices](Pencils.md)
* The pair (D(x,y),D(x,z)) has exactly the scalar classification for D. The proofs also cover other specified regular and singular Kronecker families. [Structural reductions](TwoOutputs.md)
* For the singular block with a two-coordinate vector on the left and a symmetric two-by-two matrix on the right, one observation prescribes the matrix-vector product. The primitive-output regime is decidable in polynomial space. With just the zero vector and the two coordinate vectors as labels the problem is NP-complete. Adding their sum permits instances of linear size forcing exponentially large coordinates. [The first rectangular block](L2Unimodular.md)

A decidable example in normal rank four puts the least universal bound between five and nine inclusive. An irreducible regular block of degree eight already suffices for completeness. [Rank four and rank eight](RankFourAndEight.md)

For dot products over every imaginary quadratic field, with arbitrary full additive input lattices, width two is decidable and NP-hard and width three is the first undecidable width. [Imaginary quadratic fields](Gaussian.md)

A decision classification for every pair below nine remains open in this work. Normal rank alone cannot give the scalar trichotomy for the two-output setting. At normal rank two, independent coordinate products are in P and the shared-row pair for a rank-two D is NP-complete.

## Evidence and attribution

The complexity classifications and structural reductions are written proofs. Four supporting arithmetic lemmas were checked independently with Lean 4.33.0 and their transitive axioms audited. They concern slot counts, the signed-unit lift and the valuation step. [Lean source](PencilArithmetic.lean)

The finite checks exercise [scalar residues](check_scalar.mjs), [parity matrices](check_parity.mjs), [quadratic-algebra constraints](check_pencils.py), [Kronecker windows](check_windows.py), [the rectangular block](check_l2.py), and [chain balancing and recurrences](check_high_rank.py). These are reproducible checks of specific constructions.

This work uses the project's earlier [rank-two integer completion certificate](https://github.com/Dugongue/MathProofs/blob/4722427d389c0a47de59feb5c253af5d3d6e1a1c/ManinAIFrontiers/completion/BinaryEncodedLabels.md) and [pinning of integral frames](https://github.com/Dugongue/MathProofs/blob/445a836/BilinearDiophantineUndecidability/PROOF.md). The arithmetic inputs include [Shitov's partial-matrix construction](https://arxiv.org/html/1611.01559#S4) and the [Koymans–Pagano number-ring theorem](https://arxiv.org/abs/2412.01768). The rank-two upper bound uses [Lohrey and Zetzsche on compressed exponent equations](https://arxiv.org/abs/1509.05957). The individual proofs identify where each prior theorem enters.
