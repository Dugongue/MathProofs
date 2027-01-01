# Every gap, every common observation

The gap between the projective rank of a finite graph and the Shannon capacity of its complement can be **any nonnegative real approximable from above by a computable sequence of rationals**. These are exactly the possible gaps. The capacity in the realizing examples is a known integer. Even one fixed pattern of three nonzero coordinates per vector suffices.

A second description of the same rank comes from a fluid observation problem. It allows nonlinear functions of time derivatives and arbitrary first-order decoding from entire bounded records. The proof determines exactly which sets two collections of linear differential observations can both define.

## The rank and the gap

* [Every upper semicomputable real as a projective rank up to integer translation](Ranks.md) uses a shared integer witness to check a proposed digit prefix through many small moduli. The proof uses the indexed arithmetic and matrix recovery results of [Fu, Qin, Xu and Yao, version 1](https://arxiv.org/abs/2612.47651v1). One graph can have Martin-Löf random fractional rank. For that graph, the least dimension achieving precision $2^{-j}$ eventually exceeds every computable function of $j$. Rationality and algebraicity of the rank are each $\Sigma^0_3$-complete.
* [Every upper semicomputable nonnegative real is an exact gap](Gaps.md) removes the integer translation. The same graph realizes the gap above the clique number, the complementary Lovász number and the complementary Shannon capacity. For any finite list of gaps the examples can have equal orders and matching chromatic and fractional chromatic numbers.

## What a record defines

* [Exact intersections of observation languages](Intersections.md) proves the common-definition rule for one linear family of Navier–Stokes flows. Allow arbitrary real parameters. If one observer sees $f'$ and another sees $f'+f$, the sets both can define are exactly those definable from $f''+f'$. The theorem covers arbitrary intersections of modules of differential operators on different traces.
* [The price of nonlinear observation](Decoding.md) proves an algebraicity criterion for decoding nonlinear functions of finite jets. With separation of first variations at each vertex and decoding across edges, the infimal cost is projective rank. Constant linear observations and decoders give the same infimum.

## Moving observations

* [Which relaxation spectra reveal a whole random trajectory?](Motion.md) characterizes recovery from one mean velocity component. A sensor may carry a random signed measure of exponentially relaxing modes. Under the stated moment, clock and tail assumptions the entire joint law off zero input is recoverable exactly when the allowed rates are rationally independent. There are also linear estimates from arbitrary clusters of exact samples.
* [Two copies of a single spectrum](TwoSpectra.md) constructs a fixed compact perfect spectrum that works at every scale separately. Whether the union of two scaled copies still works is a complete $G_\delta$ condition. It is $\Pi^0_2$-complete on a computable sequence of scales from one cubic, and $\Pi^0_3$-complete when a finite graph specifies the relative scale by its rank gap.

## Canonical choices

* [How many random bits must two representatives share?](Agreement.md) constructs a decidable oracle with a single large class at each sufficiently large length. For uniform polynomial-time processors with shared entropy rate at most $r$, the supremal asymptotic agreement guarantee is $\min(r,1)$. The separate finite-class result gives the exact shared-seed tradeoff for nonempty row choice and for paths with certificates.

These seven informal mathematical proofs use the cited results as inputs. In particular the graph construction depends on the indicated preprint theorems. The observation statements concern regular small-data flows and exact measurements.
