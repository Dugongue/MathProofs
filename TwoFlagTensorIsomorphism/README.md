# Special-linear tensor isomorphism from two source flags

These are informal proofs about [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/abs/2306.03135). The base field is fixed and finite. The question of a polynomial-time reduction from unrestricted special-linear tensor isomorphism to ordinary tensor isomorphism remains open.

## Main result

Suppose **two** of the three source spaces have given flags preserved by all ordinary source automorphisms. In bases adapted to those flags, suppose we have a polynomial list per successive block containing its possible joint column images under all ordinary comparisons to the target. The lists can contain false positives. No target flags, automorphism generators, bounds on block dimensions or information on the third mode are required.

[The flag theorem, Sections 6–8](Gates.md) reduces **any prescribed simultaneous determinant triple to one ordinary TI instance** in deterministic polynomial time under these hypotheses. It uses three facts.

1. Even without knowing the target flag, linear tests controlled by ordinary comparisons read the quotient coordinates of the proposed images.
2. A tuple of graded maps matching genuine automorphisms on every three blocks need not itself lift. Its three determinants always do. For each relevant prime, a Sylow subgroup permits a simultaneous splitting, and trilinearity checks that action on three blocks at a time.
3. To impose these local conditions in one ordinary comparison, the construction makes equivalent labels by parity equations on a graph of possible maps. It permits incomplete orbits of extraneous candidates to stay fixed. The orbits containing the identity maps are always complete.

Section 8 supplies a sufficient test using just the tensor entries. In general the existence of short computable candidate lists is a substantive restriction. Even a unique comparison modulo scalars does not tell us how to list possible images efficiently.

## Related results

* [Signed local comparisons](Extra.md) gives an alternative using linear equations on overlapping lists for particular nonabelian actions. It proves how to reconstruct determinant values through nilpotent quotients and direct products of simple groups.
* [Three adjoint algebras](Reduction.md) gives a polynomial-time Turing reduction on a testable class using multiplicities in simultaneous radical layers. It proves ordinary isomorphism cancellation and an exact formula for determinant sets after tensoring by rectangular matrix multiplication.
* [Determinant spectra over all finite extensions](Extensions.md) applies that formula to select primary conditions with a single fixed enlargement. The hypothesis is that whenever comparisons exist at an extension degree, at least one has base-field determinants. The result applies in particular to pairs already ordinarily isomorphic over the base.
* [Representations of linear and symplectic groups](Rigid.md) gives a single ordinary decision instance for supplied covers by representations of certain groups, including arbitrary symplectic ranks and extension degrees with the generator data of Section 8. A highest-weight dimension bound controls the intermediate constructions.
* [Recovering hidden fields](Torus.md) uses ordinary comparison queries to recover hidden scalar actions from sufficiently large semilinear groups. It computes all determinant triples under the stated hypotheses on successive quotients.

The results distinguish many-one reductions, which produce a single decision instance, from Turing reductions, which may depend on earlier answers. No formal verification or priority claim is made.
