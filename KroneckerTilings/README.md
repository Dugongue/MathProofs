# Kronecker coefficients by tiling three-way tables

[Three-way tables tiled by triples of tableaux](Tilings.md) proposes a positive counting interpretation for all partition triples in [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). A starting table generates a list of allowed relabelings prescribed by semistandard tableaux. The theorem proves that all tables can be covered exactly once in this way. Every complete tiling has the same number of starting tables of each shape, equal to the Kronecker coefficient.

[Run the finite construction](Solver.md) to see the two starting tables for the triple $(3,2),(3,1,1),(3,1,1)$. The program uses only tableau generation, relabelings and matching. It does not call a character or multiplicity routine.

**What remains open.** The tiling can be enormous. No polynomial-time test is known here for a table to be selected by the general rule. Thus whether this construction meets the intended standard for a combinatorial interpretation depends on the verification requirement. The general $\#\mathrm P$ question remains open in this work.

## Three families with shorter witnesses

* [Directed edges](Minor.md) gives a tableau rule with prescribed net weights when successive rows are sufficiently separated. It realizes arbitrary binary margin counts. A separate determinant algorithm works on unrestricted triples with running time controlled by the smallest number of cells outside one row or column.
* [Ballot tableaux](Paths.md) replaces the first correction below a stability bound by a test for joining two rows. At defect one it realizes every Littlewood–Richardson coefficient both as a single ordinary coefficient and, separately, as a jump between two sizes.
* [Binary tables near a simplex](Compact.md) treats the first energy layer and part of the second by local moves. A separate block decomposition covers families with arbitrarily long sequences of moves.

The notes specify which hardness conclusions use [Panova's unary counting result](https://hexagonmath.org/pdf/2611.01117v1) and which extensions use the [two-row forest rule](https://arxiv.org/abs/2612.11653). They include finite checks. These are written proofs for independent review, with no claim of priority, formal verification or accepted resolution.
