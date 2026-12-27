# Local arithmetic and combinatorial methods for five ProofAtlas problems

These are informal proofs for review. Numbering follows [ProofAtlas v36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each note proves a restricted result or a related structural theorem. The five unrestricted questions remain outside these arguments. No priority claim is made.

| Rank | What the argument establishes | Remaining restriction |
|---|---|---|
| [50 · Tate–Shafarevich groups](Survival.md) | A prescribed finite subspace of period dividing an odd prime survives in infinitely many disjoint cyclic extensions with compatible local splitting. A fixed elliptic curve gives arbitrarily many pairs of everywhere soluble plane cubics without points over one cyclic cubic field at a time. | The extension varies. This gives no fixed-field finiteness theorem. |
| [114 · Rationally connected varieties](Multinorm.md) | Explicit locally isomorphic multinorm data give weak approximation for arbitrary nonzero polynomial right sides. A subfamily has neither a rational section nor stable rationality. | The norm algebras have a prescribed multiquadratic structure. |
| [156 · Brauer–Manin for curves](Curves.md) | A density argument permits finitely many unrestricted primary components in a rank-zero criterion for curves. | A nonconstant map to an abelian variety with finite rational group and the indicated control at the remaining primes is required. |
| [464 · Cubics in ten variables](Cubics.md) | Singular points of degree at most seven suffice except possibly primitive sextics. Larger orbits are treated by interpolation and a subgroup chain. | The singular orbit hypotheses are sufficient conditions. |
| [485 · Latin transversals](Transversals.md) | An eventual integer criterion and a sharp logarithmic count hold for independently relabelled group blocks, including a weighted allowed-cell version. | The quotient and prime are fixed, and the abelianization exponents satisfy a power saving. |

The common ingredients are the distinction between local and global signs, Galois permutation sets, and complete mappings. The proofs give the constructions directly.

## Reproduction

Run [check.py](check.py) with Python 3.10 or later and SymPy. It checks the elliptic polynomial and cocycle calculations, exhausts all 384 complete mappings of the three-dimensional binary vector space for the multinorm tests, checks signed incidence indices for sample Latin squares and verifies the cubic residual-degree calculation through degree 250. These finite checks cannot certify the general arguments, the density estimates or the cited theorems.
