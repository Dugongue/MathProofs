# Monotone approximation near the all-ones input

**Where does factor-two approximation of the permanent become exponentially costly?** For $h=A/\sqrt n$ and fixed $A>0$ the proposed sharp transition on $[e^{-h},e^h]^{n\times n}$ is
$$
A_*\approx 2.12416825087539.
$$
For $A\le A_*$ polynomial size suffices, including equality. For $A>A_*$ the minimum monotone size is $\exp(\Theta(\sqrt n))$ even on the center and two-value rank-two sign tests. More generally the sharp size on the full box is $\exp(\Theta(nh))$ for $A_0/\sqrt n\le h\le1$ for any fixed $A_0>A_*$. For bounded $h\sqrt n$ above $A_0$ this follows by restriction to the smaller full box, and for larger values by the partition principle.

## Critical scale and restricted inputs

* [Transition and boundary construction](Transition.md) gives the exact constant for every fixed approximation factor, with a polynomial-size construction at equality.
* [Lower bound and extremal calculation](ThresholdLower.md) proves optimality even for circuits of size $\exp(o(\sqrt n))$.
* [A single extra input](Principal.md) gives a polynomial-to-exponential separation on positive semidefinite matrices of rank at most two.
* [Rank-two list rates](RankLists.md) determines deterministic and randomized exponential rates when the approximator is a weighted list of permutations.
* [Optimal randomized size](Shrinking.md) gives matching bounds on all polynomially shrinking boxes. For $n^{-1/2}\le h\le n^{-\epsilon}$ the size is $\Theta_{K,\epsilon}(n^2h^2)$.
* [The Gaussian limit](Gaussian.md) characterizes fixed-length list success at the critical scale and proves linear pointwise randomized circuit complexity there.

The original partition lower bound uses only an upper estimate at the corners and a lower estimate at the all-ones input. More generally, for the permanent, the hafnian and several matching and path polynomials, either the logarithmic distortion is $\Omega(nh^2)$ or the log size is $\Omega(nh)-O(\log n)$. These are bounds on one circuit working simultaneously on the prescribed inputs. The upper bounds allow nonuniform choices of constants.

[Numerical checks](check_transition.py) reproduce both threshold constants and test the moment identities by finite enumeration. They require only the Python standard library.

## Reading order

1. [The partition principle](Principle.md) proves the size–accuracy alternative. Random vertex signs control the mass of monomials with wrong incidence counts. Independent replacement of one factor at a time then associates a fixed partition to a large share of each product. Suppressing crossing edges detects this concentration.
2. [Dense families and matching upper bounds](Dense.md) proves a sufficient counting condition and both upper bounds. For complete symmetric families the optimal polynomial-size logarithmic distortion has order $nh^2$ when $nh/\log n$ grows without bound.
3. [The cubic threshold](Cubic.md) proves a degree-two versus degree-three distinction for bipartite perfect matchings using local sparsity and the binary cycle space. It also gives a two-value lower bound under an output-degree restriction.
4. [Hamilton paths and cycles](Paths.md) treats every regular tournament and constructs sparse oriented hosts with indegree and outdegree three, arbitrary fixed minimum directed girth and a whole interval of long path lengths.
5. [Corner tests and cancellation](Corners.md) reduces the test set and gives consequences for absolute contributions in signed circuits and for finite mixtures of nonnegative circuits.

## Extensions

6. [Rank two already suffices](RankTwo.md) restricts the permanent lower bound to sign matrices after entrywise logarithms and proves a size law for sparse random permutation families.
7. [Collisions of independent factors](Incidences.md) treats partial coverage and arbitrary bounded fixed demands.
8. [Design polynomials](Designs.md) applies the collision theorem to rectangular permanents, all fixed positive matching densities, regular spanning templates, partial Latin squares and simple designs of every fixed index.
9. [Permutation lists](Lists.md) determines the leading exponential rates for simultaneous and pointwise randomized approximation in the weighted list model.

## Context and scope

The exact monotone model goes back to work including [Jerrum and Snir](https://snir.cs.illinois.edu/listed/J7.pdf). The target here is multiplicative approximation on strictly positive inputs, so forbidden monomials can carry nonzero mass. The Hamilton path application takes motivation from [Brukhman's directed path theorem](https://arxiv.org/abs/2612.09406) and uses the counting theorem of [Ferber, Krivelevich and Sudakov](https://arxiv.org/abs/1212.4667). The proofs of the approximation principle and its sharp size law do not depend on a directed path theorem.

These are mathematical research notes. Priority has not been established. The bounds concern nonnegative arithmetic circuits, and the cancellation conclusion is conditional on the size of a signed circuit. Algorithms using division, general subtraction or uncontrolled randomized mixtures have different resources.
