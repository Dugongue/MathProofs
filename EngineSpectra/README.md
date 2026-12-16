# Joint spectra of rational metric graphs

For a finite list of systems let $v(k)$ record the dimensions of their solution spaces at the same positive wave number $k$. Each system consists of finitely many intervals of positive rational lengths with rational self-adjoint linear boundary conditions. The equation on each interval is $-f''=k^2 f$.

**A nonzero multiplicity vector occurring even once occurs with positive density.** More precisely, the [algorithm](Source.md) computes a positive rational $q_v$ for every such vector and
$$\#\{0<k\le K:v(k)=v\}=q_v K/(2\pi)+O(1).$$
The count is of distinct wave numbers. Each vector splits, up to finitely many terms, into sequences asymptotic to arithmetic progressions. The [proof](Proof.md) gives a rate for convergence to their phases.

Consequently two such systems sharing even one positive eigenvalue share a positive density of wave numbers. Agreement of their multiplicities outside a set of zero wave-number density implies agreement at **every** positive eigenvalue. The same conclusion holds for any Boolean combination of simultaneous multiplicity tests. These statements are specific to positive energy. Zero and negative energies are computed separately.

The approach combines the Engine's polynomial gcds, trigonometric and exponential sign calculations and adaptive observation planning. It uses exact arithmetic with a written proof. For background on quantum graph boundary conditions see [The Isospectral Fruits of Representation Theory](https://arxiv.org/pdf/0812.2282). For a different setting involving generic lengths and common spectra see [Generic Laplacian Eigenfunctions](https://www.lioralon.net/_files/ugd/594002_b6ea4776d6ef48e9b4d252fcf38c591f.pdf). We make no priority claim.

## Example

Compare a Dirichlet interval, a Neumann interval and a circle, each of length one. The nonzero positive profiles are $(1,1,0)$ and $(1,1,2)$, each with $q_v=1$. Odd multiples of $\pi$ give the first and even multiples the second. At zero the vector is $(0,1,1)$.

```json
{"graphs":[{"lengths":[1],"boundary":[[1,0,0,0],[0,0,1,0]]},{"lengths":[1],"boundary":[[0,1,0,0],[0,0,0,1]]},{"lengths":[1],"boundary":[[1,0,-1,0],[0,1,0,1]]}],"legal":["atleast",1,1],"tests":[[["atleast",0,1],1],[["atleast",2,2],2]],"accept":{"zero":["sign","zero"],"even":["atleast",2,2],"odd":["and",["sign","positive"],["not",["atleast",2,2]]]},"budget":3}
```

The unknown energy is promised to be in the Neumann spectrum. The optimal price to distinguish zero, even and odd is three.

The negative-energy distinction is real. On one interval impose $f'(0)=a f(0)$ and $f'(1)=a f(1)$ for rational $a\ne0$. The positive spectrum agrees with Dirichlet, but $e^{ax}$ is a mode at the isolated negative eigenvalue $-a^2$.

## Use

Save the example as case.json and run `python spectra.py < case.json`. Use [the two listings](Source.md) with phase.py from [EnginePhase](../EnginePhase/Source.md), bivariate.py and expsigns.py from [EngineExponential](../EngineExponential/Source.md), [real_charts.py](../RealObservationCharts/RealCharts.md), [markov.py](../EngineMarkov/Source.md) and the [base Engine](../EngineArithmetic/Source.md).

Each edge contributes four consecutive columns in every boundary row, ordered $f(0),-f'(0),f(L),f'(L)$. Each row imposes zero on the corresponding linear combination. Give two independent conditions per edge in total. The program checks the boundary symmetry condition. All rational data are integers or fraction strings.

Call `spectra.modes(graphs)` for the joint tables without the planner. The positive, zero and negative tables list attainable multiplicity vectors over all real energies of each sign. The density table pairs **nonzero positive** vectors with $q_v$. To test equality of any two complete real spectra with multiplicity, check equality of their coordinates throughout the three tables. For global spectral inclusion with multiplicities use coordinatewise inequality.

The legal condition and answer formulas use Boolean constants and prefix and, or, not with these predicates.

| Predicate | Meaning |
| --- | --- |
| `["atleast",i,m]` | Multiplicity at zero-based index $i$ is at least $m$. |
| `["le",i,j]` | Multiplicity at $i$ is at most that at $j$. |
| `["sign","positive"]` | Energy is positive. The other labels are zero and negative. |

Tests pair formulas with positive integer prices. The budget is a nonnegative integer. The planner minimizes the largest total path cost.

Run `python test_spectra.py` for checks including a subdivided interval, coupled conditions, Robin eigenvalues and commensurable boundary grids. Tests cross-check positive profiles against a separate trigonometric sign procedure and verify the multiplicity-weighted leading count. Symbolic determinants and sign decompositions can grow rapidly, particularly with large common length denominators.
