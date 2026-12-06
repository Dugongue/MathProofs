# Reverse mathematics of Manin/Lens witnesses

For a fixed verifier, asking for some exact witness, asking for a canonical one, and asking for the entire fibre can have different logical strengths. These proofs measure those strengths over \(\mathsf{RCA}_0\), using the finite-witness graphs, stable-map choices, Whitehead attachments, Hopf observations, and synchronous checkpoint fibres of the project.

| Output or principle | Exact strength | Where the reversal holds |
| --- | --- | --- |
| Finding a promised finite witness, positive-deficit conic choices, or binary path selection with a unique live prefix and supplied move lists | \(\mathsf{RCA}_0\) suffices | Finite certificates or recursive finite search |
| One last-event cutoff for finitely many individually stabilizing rows | \(\mathsf{B}\Sigma^0_2\) | Disjoint three-vertex paths and isolated vertices with neighbour lists |
| Designated component or least component bound, given a numerical bound | \(\mathsf{I}\Sigma^0_2\) | Bipartite linear forests of degree at most two with neighbour lists |
| Exact stationary law or orbit with positive reference mass | \(\mathsf{WWKL}_0\) | A fixed Hopf observer, including unbounded unary witnesses under raw fair coin |
| Exact finite-to-infinite sign, conic or sphere-extension witness | \(\mathsf{WKL}_0\) | A matching with pinned signs, a torus, one fixed two-conic evaluator, or maps to \(S^2\) |
| Exact finite-to-infinite stationary witness on the binary carrier | \(\mathsf{WKL}_0\) | One fixed periodic Hopf flow, even with the approximate orbit sequence supplied |
| Exact integral or fractional transport | \(\mathsf{WKL}_0\) | Bipartite path forests with complete lists on both sides and a fixed conic certificate on each admissible edge |
| Exact reachability, component names or uniform finite-terminal stabilization | \(\mathsf{ACA}_0\) | Degree-two graphs with components of size at most three, using the stated input codes |
| Exact shortest length with positive connectivity witnesses | \(\mathsf{ACA}_0\) | A supplied four-edge path and shortest lengths only 2 or 4. Edge-membership input |
| Lexicographically least compact pairing, extension, or integral transport | \(\mathsf{ACA}_0\) | An explicit feasible witness is supplied in the reversals |
| A branch on the unlisted two-move checkpoint carrier | \(\mathsf{ACA}_0\) | At most one prefix of unbounded extension height per level |
| Normalized conditional law, total variation modulus, or weak subsequential limit | \(\mathsf{ACA}_0\) | A fixed observer with reference mass at least \(1/2\) for conditioning, or a sequence of single periodic orbit laws for weak convergence |
| Prescribed pruning, exact well-founded rank, comparisons, or clopen determinacy | \(\mathsf{ATR}_0\) | A fixed synchronous monitor with the tree or payoff supplied on the visible tape |
| Pruning through stabilization, all live prefixes, the largest perfect subtree, or the lexicographically least decoded Baire lift | \(\Pi^1_1\text{-}\mathsf{CA}_0\) | The same monitor, including fixed default-witness versions of several reversals |

## Proofs

- [Graph comprehension](GraphComprehension.md) gives the finite-witness reachability, induction, bounding and distance reversals. It states the hypotheses under which the classical two-cone incidence construction transfers the exact lengths to rational chain length and stable-map degree.
- [Compact pairings and geometry](CompactPairingsAndGeometry.md) gives matching, torus and degree-two conic realizations, along with the distinction between a numerical branching bound and a supplied finite move list.
- [Whitehead extension](WhiteheadExtension.md) realizes the pairing principles as a countable extension problem to one fixed sphere, with finite PL data on every cell.
- [Unit transport](UnitTransport.md) proves the exact two-sided fractional reversal and the canonical integral reversal with a matching supplied.
- [Stationary compactness](StationaryCompactness.md) distinguishes positive-reference existence, exact conditioning, variation convergence and weak subsequential convergence for the same observer.
- [Transfinite fibres](TransfiniteFibres.md) uses one prefix-synchronous checkpoint code for all the transfinite and game statements. It specifies the node order and the difference between terminal pruning and perfect-subtree extraction.

## Reading the calibrations

\(\mathsf{RCA}_0\) supports recursive comprehension and induction for \(\Sigma^0_1\) formulas. The graph results separately measure bounding and induction at the next first-order level. \(\mathsf{WWKL}_0\) asserts paths through positive-density binary trees and \(\mathsf{WKL}_0\) asserts paths through infinite binary trees. \(\mathsf{ACA}_0\) provides arithmetical comprehension, including the range of any injection. \(\mathsf{ATR}_0\) iterates arithmetical constructions along a supplied countable well-order. \(\Pi^1_1\text{-}\mathsf{CA}_0\) forms sets defined by universal set quantification, including the well-foundedness set of a sequence of trees. The proofs use these standard equivalences and give explicit reductions for the stated Manin/Lens representations. [Simpson, Subsystems of Second Order Arithmetic](https://doi.org/10.1017/CBO9780511581007)

The base-theory claims concern countable codes with the inputs and outputs specified in each proof. The stable-map and Whitehead results read explicit finite geometric witnesses. The smooth-envelope and rational-incidence transfers are classical realizations and retain their stated hypotheses. The transfinite results measure checkpoint prefixes with the visible input treated as a set parameter.

The project constructions build on the [Manin/Lens manuscript](https://hexagonmath.org/2612.00539v1). These notes give new applications and restricted reversals with the standard reverse-mathematical results credited in the proofs.

## Verification

The subsystem equivalences and geometric realizations have written proofs. [Finite witness calculations in Lean](FiniteWitnessChecks.md) checks the integer sign equation, composition of two signed pairings, and the alternating weights forced along a finite fractional transport arm. The Lean theorems cover these arithmetic steps.
