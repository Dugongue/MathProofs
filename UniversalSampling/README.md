# Universal sampling by one velocity component

How many real readings identify a random state with at most $s$ possible values? If the state space can be any compact metric space of dimension at most $d$, the exact worst-case answer for continuous observations is

$$
2s(d+1)-1.
$$

The upper bound uses a single scalar sensor in the unforced three-dimensional Navier–Stokes equations. The representation of the state space by initial fields is part of the construction. The lower bound permits arbitrary continuous functions of the whole law. Each known erasure costs one more sample and each arbitrary replacement costs two.

## The two main proofs

**[The exact cost of observing an unknown finite mixture](Sampling.md)** proves the dimension theorem and realizes any finite list of continuous tests on a compact metric space as vertical velocities at prescribed times, up to a fixed translation and scale. One can fix the list of available times to be all positive rationals. Even overlapping averaging windows work when the time measures are linearly independent. For a finite schedule the selected copy of the state space may depend on the tests. A separate result gives one copy for almost every tuple of times and for every tuple from a suitable Cantor set.

**[Entire initial velocities whose mean traces determine every input law](Entire.md)** shows that every sequence of positive times tending to zero determines arbitrary probability laws on the parameter ball. In fact the difference of the mean traces of two distinct laws has a fixed strict sign sufficiently close to zero. The proof separates the heat rates in a nonlinear interaction and bounds the sum over its possible time orderings. Spatial entireness here allows unbounded Fourier support. A separate version with smooth compactly supported fields drops the common radial spectrum.

The construction in Sampling combines both results on one linear family. The initial fields are horizontal, spatially entire and small, with identical radial energy spectra on the unit sphere. The vertical heat signal is zero. The mean always refers to averaging after the nonlinear evolution. One can require arbitrarily many lower moments of two preparations to agree.

## Two consequences for exact observations

**[Comparing, naming and reproducing one exact mean](Names.md)** gives an exact average accuracy bound for adaptive polynomial zero tests. It yields an oracle separation even for classes of size at most two. Access to exact comparison suffices for naming, while randomized lists fail to reproduce a common representative with inverse polynomial probability. The separation is relative to almost every oracle and also holds for a decidable oracle.

**[Which tracial limits can one observation realize?](Limits.md)** identifies the full limiting distance profiles of every graph with limits of normalized matrix projection ranks with vanishing edge overlaps. For every rational $q>2$, reaching $1/q$ is $\Pi^0_2$-complete even on a family with the complementary Lovász number and unrestricted tracial optimum fixed. On affirmative instances no computable bound in graph order and accuracy suffices even to capture one percent of the center's mass.

To use these last two results with the same spatially entire family, impose the algebraic-input conclusion in §6 of Sampling. At a prescribed time this gives exactly the injectivity on finite algebraic signed preparations used in [One time, every order](../ContrastThresholds/Windows.md). On a positive window Entire gives identification for unrestricted laws. The parity and trace formulas of that earlier proof are identities of input measures, so both applications carry over unchanged.

These are informal mathematical proofs. Single-time identification uses exact values. The graph tolerances concern the recovered metric, and the complexity statements concern finite descriptions. Neither supplies a finite-precision physical implementation.
