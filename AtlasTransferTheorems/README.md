# Four transfers in tiling, graph covers, geometry and Latin squares

Numbering follows ProofAtlas edition 36, correction 5. The two complete arguments below build on recent preprints that already give affirmative answers. The other two notes prove restricted theorems. These are mathematical proofs for review. No priority claim is made.

| Rank | Question | Scope of the argument |
| --- | --- | --- |
| [404](Tiling.md) | Coven–Meyerowitz tiling | Full necessity of (T2), following Li and coauthors and Prajapati. A simultaneous digit bijection also removes cyclic Sylow factors from the universal spectrum question. |
| [429](Covers.md) | Berge–Fulkerson conjecture | Partial. If a covered five-port fragment fails one pentagon order, every other order extends at least $4/37$ of its labeled covers. The number of covers of that fragment must be divisible by $37$. |
| [490](Steiner.md) | Gilbert–Pollak inequality | Full planar bound following Bardamov, with movable ultrametric heights. A fractional version assigns each spanning edge across network edges under simultaneous mass and length budgets. |
| [491](Latin.md) | Ryser–Brualdi–Stein conjecture | Partial. Lift a prescribed connected 3-plex through ternary blocks under kernel or distance hypotheses. The last section treats arbitrary Latin blocks of order three under a separate dimension condition. |

## How the transfers work

The Universal Engine question in each case is which information must survive a change of domain for an answer to transfer back.

* **Tiling.** Unique representations imply a partition into full rows or full columns over a coprime quotient. A convolution identity modulo a prime fixes the direction globally. Recording digits with their lower prefixes then permits replacement of a factor while retaining every complement.
* **Covers.** A fragment transmits counts for specified boundary labels. A split of the six colors expresses those counts as a sum of products. Nonnegativity and path switches restrict the entire matrix if a pentagon fails. The argument does not yet exclude such a matrix.
* **Geometry.** The heights of a hierarchy can vary independently of Euclidean distances until a contact becomes tight. An extremal motion forces a triangular lattice. Cutting at all thresholds and applying linear duality then gives one allocation valid for every increasing concave cost.
* **Latin squares.** Eliminating offsets turns the demand for all local twists into a question about representing every linear functional by signs. Short codewords control the obstruction. A general Latin square need not admit this block decomposition.
