# Observer budgets, common restrictions and intermediate degrees

The starting point is Yuya Uezato's [*An Undecidable Automata Problem Easier than the Halting Problem*, v1](https://hexagonmath.org/2612.07767v1). In his problem one factor of an accepted word must match a target on every observer. The shortest qualifying word is selected, breaking ties lexicographically. Asking for its longest constant run can have intermediate Turing degree.

Two questions organize these proofs. What changes when we vary the resources of the observers? When can several local answers be realized by one witness?

## Unbounded selection

1. [Intermediate degrees at variable observer budgets](Scales.md) proves the sparse-bit threshold away from equality for power-law budgets. With two heads on each side, rational exponents and coefficients in $(0,1]$ give a dense chain of intermediate degrees. The proof allows any computable finite list of lengths containing the candidate's own length.
2. [One family with intermediate sections](Slices.md) shows that every infinite c.e. set of tags yields a complete joint problem and a complete existential projection. A single smooth quartic over the integer plane has this pattern in its integral image. The last section gives conditional applications to mapping degrees and bilinear differences.
3. [Factor orders inside graphs and ordinary tensors](Models.md) realizes contiguous factors exactly by induced copies in simple graphs and idempotent corners of multiplication tensors. The selector reads the intrinsic ordered types. The graph and tensor forms of the run statistic use edge and radical dimensions respectively.

## Finite simultaneous observations

4. [Simultaneous factor profiles in finite products](engine.md) treats several observation modes driven by one word. It gives a sharp threshold for many disjoint copies, an eventual rational affine formula on residue classes and a realization of every nonempty downward-closed family of successful observation sets.
5. [Simultaneous restrictions of trilinear forms](tensor.md) proves the exact auxiliary dimension $\lceil sd^2/3\rceil$ per mode for a host of $s$ named forms under graph restrictions of dimension $d$ over a finite field. A separate inverse formula prescribes every diagonal rank difference table with zero empty entry.
6. [Simultaneous linear observations for permutable binary flags](flags.md) gives a sufficient condition for a single reduction to graph isomorphism using linear systems with shared hidden variables. It includes families with superpolynomial lower bounds on invariant spanning lists for both a code and its dual.

The first three notes use the automata results directly. The last three take the common-witness condition as a mathematical question in its own right and give separate proofs. An observer profile, a group orbit and an exact tensor have different equality tests. The results concern the specified tests. Neither an unrestricted GI versus TI decision separation nor an unrestricted graph reduction for all flags is claimed. These are informal proofs for review.
