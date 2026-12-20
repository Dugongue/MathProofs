# Arithmetic activation in systems of finite alternatives

**Can a system define $z=xy$ on its scalar inputs using only a conjunction of constraints and auxiliary witnesses?** For the coupled language here, three finite tests answer this question. The same tests decide whether all existential problems in the language admit a uniform reduction to linear integer arithmetic or whether they can express every computably enumerable relation.

## The main theorem

[The invariant and proof](Invariant.md) allow scalar polynomial gates with nonnegative coefficients, a finite library of Boolean tensors on vectors of finite sets, interval pins, endpoint observations and calibrated local readings. An instance may share variables across the library. Form a single bit by taking the OR of these tests.

| Test | What activates arithmetic |
|---|---|
| Scalar | A polynomial has nonzero additive defect. |
| Interaction | Some restricted tensor support disconnects, or overlapping neighborhoods of a shared vector type have no common refinement at a context. |
| Measurement | A local table has a closed walk of nonzero total weight on its binary shift graph. |

At zero, existential formulas on scalar parameters are Presburger definable. At one, multiplication is definable on the actual scalar sort, existential truth is computably enumerable complete and quantified games reach the arithmetical hierarchy. The measurement result specifies the calibration allowed. These claims are relative to the stated language.

For example, take three observations of a two-entry vector of finite sets. They return $X$, $Y$ and $X\cup Y$. Every pair of observations stays on the decidable side. Together the three activate arithmetic. In another example a cardinality reading alone, with ordinary sumsets and interval probes, recovers a product by measuring coverage at two successive widths.

## Three extensions

* [Local factors and global networks](Networks.md) computes the network obstruction from transitions within individual factors. It gives an exact deletion measure and a condition under which a cycle in a hypergraph incidence graph is equivalent to activation.
* [Higher topology](Topology.md) uses the complex of row families sharing a column. For products of nested matrices with arbitrary joint restrictions, reduced homology in degree $j$ first occurs at $j+2$ factors. Torsion in degree $j\ge1$ first occurs at $j+4$ factors across finite threshold alphabets. These are representation bounds. Higher holes do not imply higher logical alternation.
* [Quantified monoid semirings](Monoids.md) treats finite commutative unital coefficient semirings that are not rings. Over an infinite finitely generated commutative monoid, even without cancellation, existential systems are computably enumerable complete and alternating blocks ending existentially realize their arithmetical levels. This extension does not assume the scalar sort of the main theorem.

## Scope

These results concern constraint satisfaction on finite supports, as distinct from computing numerical tensor rank. The arithmetic constructions use the unary grammar of [Jeż](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=3) and the window method of [Ganz](https://hexagonmath.org/pdf/2612.00860v1#page=166). The topology chapter discusses the related result of [Reiner and Welker](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/ReinerVictor/Reiner26.pdf#page=1).

**Verification.** Written proofs for review. The Lean excerpt in the main chapter verifies the implication from two gap-sum equations to the multiplication identity. The surrounding classifications and topology are informal. No priority claim or independent peer review is implied.