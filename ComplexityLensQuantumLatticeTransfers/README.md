# Eight conditional lattice algorithm transfers for the Complexity Lens

> **Conditional:** depends on an unpublished lattice result known only from public announcements; not independently verified.

The linked title gives a quantum time scale and two lattice families. The precise problem, input model and approximation factor still matter. This note assumes the forthcoming theorem is valid at its actual scope. Each proof states the upstream contract that would activate its algorithmic conclusion. The reductions and witness analogues themselves have written proofs. [Title and exact contracts](Contracts.md) · [Previous Lens graph-glue work](https://github.com/Dugongue/MathProofs/tree/main/ComplexityLensGlueAlgorithms)

## Integral isometry and graph glue

1. **Directed vector pins compile to ordinary integral lattice isometry.** The new lattices have rank $n+k+1$ for $k$ directed pins. Each marked transporter has exactly two lifts with explicit orientation signs. One can also use integer-coordinate basis inputs. [Proof](MarkedIsometry.md#1-directed-vector-pins-compile-to-one-unmarked-integral-lattice)
2. **Exact isometry decision yields search and counts from small spanning lists.** A stabilizer chain recovers an isometry, all automorphism generators, and exact counts by determinant sign. The lists need only span rationally. A closest-vector contract or the short-shell procedure can supply them in the stated regimes. [Proof](MarkedIsometry.md#2-search-automorphism-groups-and-sign-counts-from-a-spanning-list)
3. **Graph transport goes faithfully into primitive even integral lattices.** Every graph isomorphism has one positive lift and one negative lift. Positive lifts preserve composition. The shortest shell is a signed basis with a length gap approaching $\sqrt2$. Directed graph marks and count recovery use the specified colored extension. [Proof](Graphs.md#1-ordinary-integral-lattice-isometry-preserves-graph-transporters-with-an-orientation-choice)
4. **A searchable short shell becomes a graph and glue criterion.** The deterministic modular filter family lists every primitive short ray using a search shortest-vector contract. The full isometry coset and sign counts then transfer on the stated spanning-shell and discriminant-glue classes. Approximate search suffices under the explicit length gap. [Proof](Graphs.md#2-search-svp-lists-a-small-primitive-shell-and-exposes-a-marked-lattice-isometry-problem)

## Cyclotomic modules and exact optimization

5. **Marked Hermitian module isometry compiles to one unmarked integral lattice.** The lift and recovery are inverse on all witnesses and preserve exact counts. The underlying lattice rank doubles. [Proof](Cyclotomic.md#1-full-witness-transfer-from-marked-hermitian-modules-to-unmarked-integral-lattices)
6. **Short vectors recover the hidden cyclotomic lines.** In the balanced orthogonal rank-$r$ family, $r$ successful shortest-vector calls give a complete invariant and exact transporter counts, including for a prescribed field determinant. The proof gives a sufficient inequality for approximate calls. [Proof](Cyclotomic.md#2-shortest-vector-recovery-complete-invariants-and-determinant-counts-on-balanced-lines)
7. **Exact shortest-vector decision optimizes over the minimum shell.** Same-rank polynomial-bit queries recover a shortest vector maximizing any linear functional and then a basis of the span of all shortest vectors, even when that shell is exponentially large. [Proof](ShortVectors.md)
8. **Nearest-point recovery and counting separate.** Exact closest-vector decision yields a witness and output-sensitive enumeration. Exact unrestricted counting is #P-hard even with a half-lattice target, the optimum and two attaining points supplied. [Proof](ShortVectors.md#2-closest-vector-decision-enumerates-nearest-points-and-their-unrestricted-count-is-p-hard)

Under an unrestricted exact Euclidean shortest-vector contract, published hardness also puts NP decision and polynomially bounded witness search in bounded-error quantum quasi-polynomial time. This is a standard complexity consequence, separate from the eight proofs. [Complexity accounting](Contracts.md#a-general-complexity-consequence-of-the-shortest-vector-branch)

## Verification

The eight main proofs are written mathematical proofs. Lean independently kernel-checked the supporting sign-alignment lemma from result 1, with a transitive axiom audit. [Lean source](MarkSigns.lean) · [Audit](Verification.json)
