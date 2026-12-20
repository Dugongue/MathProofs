# Hidden alternation and internal generators

The two recurring operations are **finding a completion** and **checking every request**. The second can itself require a different completion for each request. Whether these operations generate an entire hierarchy depends on the type of their outputs, the cost of reuse and what information crosses the boundary between operations.

[Projection, coverage and reuse](Interfaces.md) identifies existential and universal elimination by two containment identities. It derives the P, NP-complete, second universal level complete and PSPACE-complete diagram for a specific typed interface, and shows exactly why removing a type restriction changes it.

## Examples with no gravitational encoding

| Problem family | Detectable feature | Consequence |
|---|---|---|
| [Integer sumsets](Sums.md) | One target versus containment of a translated sumset | NP-complete versus $\Pi_2^P$-complete |
| [Nested sumsets](Sums.md) | A totality test can feed the next projection | PSPACE-complete with unrestricted reuse, P at polynomial total weight |
| [Signed cuts and quadratic boxes](Geometry.md) | Ordered extrema and a certified endpoint rule | Every finite alternating level and PSPACE, P at logarithmic elimination width |
| [Two-branch aggregation](Folds.md) | Sections of the permitted truth tables | Full classification including parity, and singleton or pair generators for unrestricted compilation |
| [Lattice-valued observations](Tensors.md) | A nonprincipal family member among observable supports | Arithmetic activation, with bounded path depth for detecting it |

## How to use the test on a new problem

1. Identify a partial instance's visible coordinates, hidden choices and terminal observation. Prove which assignments can be distinguished at that boundary.
2. Check the containment identities. For a threshold question, prove the required extrema exist and prove any proposed discretization is valid under nesting.
3. Record whether the result is a relation that can be reused or only a final test. Follow all allowed substitutions, including polarity reversal. A missing named instruction can survive through another implementation.
4. Prove succinctness in both directions. Hardness needs a polynomial-size encoding of the required branching, wiring and leaf checks. An upper bound must evaluate every allowed instance.
5. Look for a separate tractability certificate such as bounded weight, small intermediate tables or a common preserved structure. If one applies, unrestricted nesting alone does not show hardness.

The three-body example that motivated these questions used a [typed return edge](../InternalGenerators/Graph.md). In the present formulation A is projection with permission to return a test to a reusable type. B checks complete coverage with local witnesses. This is one realization of the roles. There is no claim that PSPACE-completeness alone forces a unique pair of physical operations, or that the tests classify every problem. No separation of complexity classes or priority claim is needed. The arguments are mathematical proofs without machine verification.
