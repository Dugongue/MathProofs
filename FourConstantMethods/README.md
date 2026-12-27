# Four open constants and the limits of candidate formulas

These are partial results on the [ProofAtlas problems](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). None of the four unrestricted values is evaluated here.

## Real Grothendieck constant (203)

[One-coordinate rounding](Opt.md) solves a two-moment optimization exactly. With vanishing cubic coefficient, mixtures in which at least one test in each pair uses only one Gaussian coordinate attain a maximum linear coefficient of about 0.470. For unrestricted near-optimal rounding, the cubic components orthogonal to the chosen first-degree direction must have negative average inner product with limiting magnitude at least 0.057.

[Graded halfspaces](Dual.md) tests individual components of optimal mixtures against a dual game. A boundary identity excludes the full alternating construction, finite signed families satisfying a polynomial spanning condition, and finite supports containing grades one, three and five with positive grade-five sign and at least one negative sign. The last argument permits gaps at higher grades. The two papers leave general nonlinear rounding open.

## Square site percolation (284)

[Two cylinder tests](Critical.md) isolate separate crossing strands by alternating over exterior wires. Exact local transfer of every derivative to the boundary would preserve two different products of the checkerboard parameters. Away from equal parameters this forces zero velocity. The argument uses nonplanar exterior wirings and leaves planar and limiting identities open.

## Square and cubic walks (366 and 499)

[Compressed walks](Compression.md) retain the ordinary exponential rate after a penalty for two coordinate projections. Yet the compressed totals satisfy no linear recurrence with polynomial coefficients in length for any fixed penalty factor strictly between zero and one. The paper also treats a single span under specified hypotheses. No conclusion about recurrences for the unweighted counts follows.

## Reproduction

Run [the moment checks](opt_checks.py), [the cylinder checks](critical_checks.py) and [the walk checks](compression_checks.py) with Python 3.10 or later and assertions enabled. These finite checks supplement the mathematical arguments. External inputs, including recent preprints, are cited in the individual papers.
