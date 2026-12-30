# Certificates for nilpotent graph automorphism groups

These informal, AI-assisted proofs give a polynomial-time test of a proposed group under local bounds, a replacement for the fusion condition, and an equivalent formulation of the unrestricted problem. **Unrestricted $\mathrm{NilAut}\in\mathsf{FewP}$ remains open here.** All the UP results below are for total languages. They reject every graph with nonnilpotent full group.

## Direct recognition

Let $H$ be a proposed nilpotent subgroup of the automorphism group of a finite graph, with optional vertex colors. Write $H^O$ for its image on the orbit $O$. Use the given colors or any fixed polynomial-time invariant refinement.

**Theorem.** For fixed $k,d$ one can test $H=\operatorname{Aut}(X)$ in deterministic polynomial time from generators of $H$ under these two hypotheses.

1. Make a graph on the $H$-orbits, joining distinct orbits of the same color when one size divides the other, including equality. Every connected component has at most $k$ orbits.
2. On each orbit $O$, every normal elementary abelian subgroup of $H^O$ has dimension at most $d$ over its prime field.

Both hypotheses are polynomially testable. The graphs with nilpotent full group satisfying them form a language in UP by guessing only the canonical group table. There is no limit on the number of components or primes and no prior normalizer, fusion or centralizer assumption. In particular the theorem applies with at most $k$ orbits per color and the second bound. The [decomposition proof](Components.md) gives a finer prime-dependent variant as well.

### Why local choices suffice

If the table is too small, choose a minimal proper extension inside the graph group. Two observations make such an extension detectable.

* Its vertex orbits stay inside the components in the theorem. On a component its image either equals the proposed image or is a minimal proper extension of that image.
* On each component one can list polynomially many **solvable** groups whose union contains every element of every such extension. A nonsolvable extension can be covered by different groups for different elements.

The [combination theorem](Combination.md) then constructs a group of genuine graph automorphisms containing every simultaneously covered permutation. It imposes the graph rectangles between cells by matching the induced actions on classes of identical neighborhoods. It can merge all successful local choices after each cell, even when the generated group becomes nonsolvable. This avoids multiplying the list lengths over the components.

The [local proof](LocalRank.md) gives the covering construction. It uses the [rank lemma](Rank.md), affine actions on the orbits of a core, and in the nonsolvable case a classification result on maximal Sylow subgroups. The class of graphs admitted by this test includes groups with wreath product quotients and can have unbounded global generator number.

## The three tests

The [earlier one-vertex theorem](../OneVertexKernels/Extension.md) reduces fullness to three conditions in the unknown graph group. The following results can be used separately from the direct theorem.

| Condition | Result |
| --- | --- |
| Normalizer | [Marked vectors](Marked.md) allow a bounded number of local choices on each linear section. [Binary coordinates](Coordinates.md) handle some factorial-size symmetry groups without listing their permutations. |
| Fusion | [Transfer along maximal subgroups](Mackey.md) replaces element conjugacy by a list of normalizer tests. A filtration discards the terms that lower element-order bounds. Fixed nilpotence class gives a constant depth cutoff. |
| Point centralizers | [Combining local groups](Combination.md#application-to-nilpotent-subgroup-recognition) detects the extra group produced by the extension proof. It removes the total bound on the number of exceptional orbits when each relevant component is small. |

## A single remaining test for unrestricted recognition

The [Fitting subgroup reduction](Fitting.md) proves an equivalence to a promise question. On both sides one is given the **actual Fitting subgroup** of the graph group and a large normal elementary abelian Sylow group with an explicit basis. The graph group permutes the basis and preserves one specified pair. Accept when the graph group equals its Fitting subgroup. Reject when an involution exchanges the pair. Equivalently on this promise, one must certify that the quotient of the two basis elements is central.

A single proof word for this test suffices. The proof uses the largest remaining orbit to ensure exact stabilizers with one pin per level and the [prescribed orbital map calculation](Directions.md) to make a normal subgroup explicit. Full FewP recognition would imply the [adaptive GI inclusion](../IsomorphismWithFewWitnesses/Nilpotent.md#one-test-for-fullness).

The equivalence does not give a FewP verifier for that last test. The local results also leave cases outside their hypotheses. For example a trivial group acting on many vertices of one color has one large component of equal-sized singleton orbits.
