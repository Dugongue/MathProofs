# Graph isomorphism with unnamed orbits of the solvable radical

These informal proofs give sufficient conditions for graph comparison with arbitrarily many hidden orbits. The input is a finite simple graph, optionally vertex colored. No generators or orbit names are supplied. All bounds called fixed are independent of the input. Write
$$
 G=\operatorname{Aut} X,\quad R=\operatorname{Rad} G,\quad \Delta=\operatorname{Orb}(R).
$$
The radical is the largest solvable normal subgroup. We study $|\Delta|\ge2$.

## Results

* [Theorems 1 and 2](Supports.md) recover $\Delta$ with one successful word using groups supported on small unions of proposed cells. In the first theorem small movers need only recover the orbits. In the second, primitive local actions and bounded link components permit arbitrary ratios of cell sizes. Both have an explicit test for the supported groups.
* [Theorems 3 and 4](Refinement.md) handle long-range coupling. If a proposed partition refines $\Delta$, testing the radical of its full partition stabilizer excludes strict refinement under primitive local actions of degree at least two. Three alternative conditions force the required refinement. Together with the comparison tests this gives promise $\mathsf{UP}\cap\mathsf{coUP}$.
* [Theorems 5–7](Lifting.md) compute all lifts of a fixed cell map under a local color refinement test. An additional quotient refinement test gives the entire comparison coset. With either support recovery theorem, the local test alone and polynomial order of the actual induced cell group suffice for promise FewP on the source. A polynomial orbit bound on an extra coloring can replace the order bound.
* [Theorems 8 and 9](Recognition.md) give total UP languages by controlling how any two proposals intersect. A deterministic variant uses an equivariant list of supports.
* [Examples](Examples.md) exhibit a single diagonal kernel coupled across all cells with an exponentially large induced group, a false quotient comparison, and small movers recovering the orbits without generating the radical.

A promise statement only constrains the verifier on the stated domain. In particular, a polynomial bound on the number of induced permutations is not a polynomial-time test of that bound. For two-sided comparison use the hypotheses on both graphs. With unique successful words on both sides, run the deterministic comparison and retain the joint word for exactly the indicated answer. All guesses use fixed-length encodings relative to input order and unique padding. These arguments do not settle unrestricted GI in FewP or cover every intransitive radical.

## Notation and group facts

A cell is a part of a partition $P$. Write $S_P$ for the subgroup of $G$ preserving $P$ as a system and $K_P$ for its kernel fixing each cell setwise. Conjugation transports radicals. In particular $S_\Delta=G$ and
$$
                R\le K_\Delta\trianglelefteq G,\qquad
                R=\operatorname{Rad} K_\Delta .
$$
The equality holds because the kernel radical is characteristic in the kernel, hence normal in $G$. The same argument applies to $S_P$ if its radical has orbits $P$.

Join two distinct cells when their adjacency rectangle is nonconstant. This defines the **link graph**. The kernel $K_P$ is the direct product of its restrictions to the component unions. One can extend each restriction by the identity elsewhere since every rectangle between components is constant and each individual cell is preserved. Its radical factors accordingly, by projecting solvable normal subgroups and taking the product of the factor radicals. There is no analogous independence assumption inside a component.

Use [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) for polynomial-time group operations on generators, including stabilizer chains, orders, membership and compression. For the solvable radical use [Kantor and Luks, P16(i) and Section 9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf), taking the permitted simple groups to be cyclic of prime order. Only primes at most the permutation degree are needed. To test primitivity of a transitive group close each distinct pair under the generators and equivalence. A proper result witnesses a block system, and any such system contains a pair giving a proper result.

## Relation to earlier arguments

[GraphLocalActions](../GraphLocalActions/README.md) studies transitive radicals and primitive actions on named classes, among other settings. Compare especially [Verification, Section 2](../GraphLocalActions/Verification.md) for propagation by distinct rows and [Local radicals](../GraphLocalActions/LocalRadicals.md) for the distinction between local images and their radicals. Here the cell partition itself is hidden. The proofs give their own recovery and lifting arguments. The recursion on cell pairs also uses the group recursion behind [tree comparison](../GraphSylowTransport/Trees.md). The algorithmic dependencies are stated where they enter. No formal verification or claim of priority is intended.
