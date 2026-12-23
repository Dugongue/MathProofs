# Busy Beaver growth and the finite-graph Seese problem

**Scope.** Informal mathematical proofs for review. Seese's conjecture for ordinary vertex-set MSO remains unresolved here. No priority claim is made.

For a finite simple nonempty graph $G$, the minimum representative size at rank $q$ is the order of the smallest finite graph agreeing with $G$ on every sentence of that rank or less. Representatives range over **all** finite graphs unless explicitly restricted. We study the minimum clique-width in the same equivalence class as well.

## Growth results

* [Sharp bounds](Tower.md) use $L(k)$ obtained by starting at $k$ and exponentiating base two $k+1$ times. The maximum minimum size at rank $k$ is at most the time Busy Beaver function $B(L(k))$ eventually. On any class transducing all finite graphs, even minimum width exceeds this bound at rank $k+c$ for a fixed $c$. With parity tests the lower bound applies to every unbounded-width class.
* [The exact growth threshold](Escape.md) characterizes Seese by failure of computable majorization. It also gives an equivalent interval statement on individual graphs and the sharp single-graph result with parity. The proof identifies a sufficient transfer from ordinary to parity types that permits different representatives and nonuniform finite prefixes.
* [Coherent types](Sums.md) replaces multiple witnesses by a single sequence idempotent under disjoint union. A counterexample exists exactly when there is a computable increasing sequence of disjoint sums with effectively stabilizing types and growing width. A bounded number of types at the indicated levels already suffices.
* [Calibration](Calibration.md) realizes arbitrary computably enumerable degrees by explicit computable universes of cluster graphs with restricted representatives. In this setting absence of a computable bound can coexist with infinitely many small values. This comparison uses unbounded order as the measure. It is separate from the unrestricted graph problem.

## How little computation information can suffice?

[Counter certificates](Counters.md) use families of sets closed under single-element changes, together with a clock. They can include extra configurations. A finite table recovers the exact maximum certifiable runtime at each logical cost on a decidable class, even allowing arbitrarily many control states. With parity logic, a fixed response test on two chains of chords certifies longest halting computations with logarithmic advice in program length on every sufficiently wide graph. For the ordinary problem, a noncomputably bounded family of certified runtimes would suffice.

## Sufficient conditions in ordinary logic

Each of the next three arguments implies universality and hence the full ordinary growth rate on the stated families.

1. [Local pivot checks](Pivots.md) recover the needed responses by two successive spans. The inner checks can change with each proposed input.
2. [Prefix displays](Prefixes.md) tolerate arbitrarily many failing checks when few enough terminal responses use them. The recovery uses neither terminal order as advice nor a supplied basis for the external linear representations.
3. [External functions on traces](Traces.md) recover pair incidences even when an arbitrary unknown function is applied to each local trace. An application covers hidden inverse responses supported on supplied sets of bounded multiplicity after common corrections.

[Ambiguous lists](Lists.md) allow unrestricted numbers of disjoint alternatives. They also give a sufficient condition for absence of computable growth bounds when logical descriptions vary with depth.

The unresolved step is to obtain the needed ordinary certificates, or another source of growth escaping computable bounds, from unbounded clique-width alone. The [circle graph vertex-minor theorem](https://arxiv.org/abs/1909.08113) ensures the geometric displays. Reading their responses uses parity in general. The qualitative parity result is due to [Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003). The proofs here build on [terminal tests](../SeeseTensors/Cuts.md), [finite reflection](../SeeseTensors/Envelopes.md), [coordinate changes](../SeeseBoundaries/Logic.md) and [common-column separation](../SeeseCovers/Blocks.md).
