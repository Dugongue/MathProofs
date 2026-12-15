# Four counting problems from ProofAtlas

These written proofs concern the [December 13 ranking, edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each result replaces a different part of an optimization or multiplicity calculation with finite counts. The rank numbers identify questions. They carry no claim of an accepted resolution or priority.

## Positive counting and exact search

**[273 · Kronecker coefficients](Kronecker.md)**. A connected graph of three-way tables has a distinguished root. Forward and reverse chip moves determine whether it counts. The number of graphs is the multiplicity, and roots with an empty corner count growth on extending the first rows. This proposes a positive interpretation with finite objects. The tests use modular cancellation and the objects can be superpolynomial in size, leaving the stronger #P question open.

**[379 · Maximal determinants](Determinant.md)**. Two missing sign rows can be optimized by one interval cut. A bound on the number of prefixes with small determinant loss gives an exact algorithm in polynomial space and $\exp(o(n^2))$ time, including the option to list all maximizers. The time estimate uses [Kolpakov's Hadamard order preprint](https://hexagonmath.org/pdf/2612.00445v2). The method leaves the Hadamard conjecture and the classification of extremal designs open.

## Exact series with error bounds

**[405 · Square-lattice walks](Walks.md)**. Cutting at extrema produces a nonnegative rational series for the connective constant. Each partial sum comes with a finite upper certificate. The sharper rate, using [Lu's displacement estimate](https://arxiv.org/abs/2612.12470v2), gives finite mean spatial width for a random threshold procedure.

**[223 · Real Grothendieck constant](Grothendieck.md)**. A cutoff at degree $d\log_2 d$ reduces the spherical calculation to finitely many multipliers. Pairing half-edges then gives an absolutely convergent series with error at most $48/d$. The series uses no optimization in its terms. The computation is very large.

Neither series gives a closed form or a numerical record. The [finite examples](Checks.md) use graph elimination to test individual calculations. The general theorems have not been formally verified.
