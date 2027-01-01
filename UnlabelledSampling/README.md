# Unlabelled sampling and the random sensor

For a family of unforced three-dimensional Navier–Stokes flows, losing every time and location label costs **zero extra readings** in the sharp finite sampling problem. In a second experiment the sensor itself is random and can depend on the initial state. The mean vertical velocity determines their joint law.

## Three inverse theorems

**[The sharp sampling bound survives loss of every time and location label](Blind.md).** Fix countable lists of available times and sites, for example the positive rationals and all points with rational coordinates. For each compact metric space of dimension at most $d$ choose one representation by initial fields. The same representation works simultaneously for all $s$, all distinct sampling times from the list and all permitted sensor movements. A multiset of

$$
2s(d+1)-1
$$

exact mean readings identifies any probability law on at most $s$ states. This is sharp in the worst case even against labelled continuous observations of the whole law. Each erasure costs one extra observation and each arbitrary replacement costs two. The key analytic lemma computes how a perturbation translated far away changes the pressure signal against an existing flow.

**[One mean trace determines both the random input and the random sensor](Sensor.md).** The location drawn in a trial may be anywhere in space, with no moment assumptions. Keep the same joint distribution of state and site at each time. The means along any sequence of positive times tending to zero determine the joint law, except for the location during zero-input trials. The proof isolates nearly parallel waves with a prescribed low output frequency. This theorem uses the observation times.

**[Losing the labels while matching lower moments](Joint.md).** With paired randomized preparations one can cancel all moments below any order $m\ge2$ and identify the joint law of state and site from unlabelled readings. For at most $s$ state-site pairs the count is unchanged on countably many sites. For unrestricted sites $2s(d+4)-1$ suffice. The proof also gives recovery of unknown atom-specific delays on clocks with unique pair sums. Section 7 permits random time, random location and random input together. One exact grand mean separates any prescribed countable list of hypotheses that differ away from zero input.

These conclusions are compatible on one linear family. The initial fields are horizontal, spatially entire and arbitrarily small in any prescribed finite collection of Sobolev norms. Unit inputs have identical radial energy spectra. The free heat signal vanishes. The identifications use exact real observations and give no general uniform finite-precision guarantee.

## Two applications at a single time

[Joint, §6](Joint.md) supplies the single-time identification needed in both applications below. The comparison problem uses finite descriptions. In the graph problem the distance is a function of the recovered moment.

* **[Sharp circuit bounds for naming and choosing](Circuits.md).** A complete invariant is given directly. Almost all descriptions have one partner of equal length. Even with exact-count gates for the sampling oracle, canonical choice almost surely costs $\Theta(b2^n/n)$ in circuit size, compared with $\Theta(2^n/n)$ for the specified order tests. There are matching average bounds in the exponential size range. The model is relativized, with name access restricted to the outer circuit.
* **[Exact distinguishability and the radius of a family of mixtures](Radius.md).** Require adjacent vertices to have orthogonal supports. Minimize the largest trace distance to one center. For every rational $q>2$ and every nested pair of predicates $A\subseteq B$ with $A$ enumerable and $B$ in $\Pi^0_2$, one graph family attains radius $1-1/q$ exactly on $A$ and has that infimum exactly on $B$. The complementary Lovász number stays fixed at $q$. The conclusion uses exact edge conditions even along minimizing sequences.

All five proofs are informal. The particular recovery guarantees and their quantifiers are stated separately because the unknown labels, random sensor and random clock experiments use different data.
