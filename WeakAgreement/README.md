# Weak agreement and averaged observations

A single vertical velocity record of a three-dimensional Navier–Stokes solution gives two tests. Its decay at infinity determines which inputs are admissible. At time zero two admissible inputs agree if their readings approach one another. A representative can be compared to the whole class or just to the inputs connected to it by a continuous path inside that class.

These six informal proofs extend [Two sharp approximation thresholds](../ObservationFibers/Phase.md). All finite complexity equivalences use the same arbitrary decision oracle on both sides. They do not decide the underlying class equalities.

## How the boundary changes

[Mixtures](Mixtures.md) compares statistical mixtures of initial states by averaging their velocity records. A normalized family of dyadic averages recovers half the trace norm distance $d$ between their second moments. Fidelity $f$ lower-bounds one minus squared distance to the closest pure representative. Agreement $g$ lower-bounds the square root of one minus squared distance between answers to equivalent inputs.

| Answers | Unconditional region |
| --- | --- |
| Individual states | $f+g\le1$ |
| Averaged records | $\sqrt{1-f}+\sqrt{1-g^2}\ge1$ |

For example two states suffice to attain $f=g=3/4$ unconditionally after averaging. Outside the respective regions, deterministic polynomial-time answers with explicit support exist exactly when $\mathsf P=\mathsf{NP}$ for whole classes and $\mathsf P=\mathsf{PSPACE}$ for path components. The mixture theorem also classifies sampling procedures, including perfect agreement with a bounded clock.

[Trace norm from one vertical velocity record](TraceNorm.md) proves the measurement identity for arbitrary signed mixtures. The extra amplification can diverge arbitrarily slowly. Without amplification, two orthogonal uniform mixtures of $n$ states can have averaged vertical velocities within $O(1/n)$ everywhere in space and positive time. For individual directions in dimension $d$, exponentially many scalar averages in $d$ are sufficient and necessary at fixed distortion in the maximum norm.

## How small a gain matters?

[Strict improvement and average improvement](Margin.md) uses finite field names with an explicit length convention. Even an arbitrarily small strict gain over the individual-state boundary on each equivalent pair gives the deterministic equivalences. For path components, randomized answers of perfect fidelity yield two different criteria. A strictly positive agreement guarantee is equivalent to $\mathsf{NP}=\mathsf{PSPACE}$. An inverse polynomial guarantee is equivalent to $\mathsf{ZPP}=\mathsf{PSPACE}$.

[One polynomial-space word and a weak list test](Lists.md) gives the average-case principle behind this result. A single balanced bit on uniform inputs is predictable with inverse polynomial advantage exactly when $\mathsf{BPP}=\mathsf{PSPACE}$. The same criterion holds for hitting a field-valued word with an arbitrary polynomial-size list on an inverse polynomial fraction of inputs. The bit gives a jointly samplable pair of singleton field names for which predicting path equivalence has that exact criterion.

## Cancellation and continuous paths

[Shared bits](SharedBits.md) gives a sharp recovery probability for component-preserving round trips with no prescribed correct pairing. For $b$ shared fair bits and independent private coins, the unconditional bound is $1-2^{-b-1}$. On the nondivisible instances a fixed improvement short of perfect recovery is equivalent to $\mathsf{BPP}=\mathsf{PSPACE}$.

[Crossing times](Crossings.md) studies a different family of compact connected curves labelled by infinite chains on one cubic. Each input admits an arc. A Borel rule approximating the arc with one prescribed crossing time has optimal squared fidelity $1/k$ for $k$ possible intermediate vertices. With free timing it achieves $1/3$ for all $k\ge3$. For five vertices and two times, randomization improves the optimum from $1/4$ to $7/25$.
