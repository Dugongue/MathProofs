# Quantum entropy, index coding, matching and entanglement

Four research directions share a question. When a reduction changes the underlying objects, which parts of a witness must survive for the conclusion to remain valid?

These are proposed proofs with internal checks. They have no independent publication or priority certification. Each note identifies the external results it uses. The four entropy notes form one argument. The other three can be read independently.

## Results and proof guide

| Question | Proposed answer | Proof |
|---|---|---|
| Which cones can one measure using balanced quantum entropy forms? | The conic hull of any computably enumerable rational list, using finite sums and including zero, even when the hull is nonclosed. One matrix works simultaneously on quantum, separable, diagonal, stabilizer and field-specific rank cones. | [Images, §1](Images.md) and [the path and simulation estimates](Transfer.md) |
| Can the number of parties be bounded effectively when only the number of measurements is fixed? | Yes, for reproducing the closure of a rational quantum image. The replacement preserves all homogeneous linear inequalities and uses balanced integer forms. | [Images, §4](Images.md) |
| How much logic fits in three measured coordinates? | A single ternary predicate suffices for full second-order arithmetic over the ordered additive real line. The same three forms give co-c.e.-complete weak validity. For varying three-row maps closedness is coanalytic complete. | [Images, §§2–3](Images.md) |
| Can a single mutual information have a noncomputable optimum? | Yes on a normalized face specified by vanishing CMIs. No computable penalty schedule achieves every requested accuracy. A fixed face with two real marks gives all closed convex subsets of the cube. | [Sections](Sections.md) |
| How large can a quantum implication factor be? | Every positive left-c.e. value and infinity occur with distinct elementary CMI premises and one mutual information conclusion. | [Factors](Factors.md) |
| Can a nonlinear broadcast always eliminate a one-symbol loss when the limiting rate is three? | Deciding finite attainment is undecidable even at a fixed base. An independent Boolean construction gives one gap simultaneously at every base and width. Both arguments extend to guessing games. | [Coding](Coding.md) |
| Does Exact Matching admit a deterministic polynomial algorithm with a dense fractional matching? | Yes with bounded total deficit, including dense regular spanning subgraphs, arbitrary extra edges and robust random hosts. A polynomial algorithm on regular graphs of degree at least any fixed power strictly between zero and one would suffice for the unrestricted problem. | [Matching](Matching.md) |
| Can strong symmetries coexist with hard entanglement tests? | A deterministic reduction gives a separable ensemble in the positive case and a quantitative Schmidt rank obstruction across all cuts in the negative case. The rank gap multiplies under tensor powers and extends to unital channels. | [States](States.md) |

## Where the transfers enter

* **Entropy.** [Chen's universal image theorem](https://arxiv.org/abs/2612.24922v1) supplies the classical instruction table, tree arithmetic, selectors and finite witnesses. [Peng's spectral path method](https://hexagonmath.org/pdf/2612.02058v1) provides the quantum starting point. The proposed extension centers each physical slot, recovers monotonicity on a restricted set of outputs and controls a change of grouping in either direction. A one-sided estimate would lose the reverse additions in the computation tree.
* **Coding.** The linear construction in [One extra symbol in linear index coding](https://hexagonmath.org/pdf/2612.03015v1#page=1) motivates the rate and spare budget. A finite transformation model extracted from one broadcast fiber lets a selector detect unequal group words without assuming linear decoders.
* **Matching.** An unsuccessful short repair produces a bounded set to delete. Weighted flow bounds control the remaining cut, but zero-weight edges can also be used by perfect matchings. The second path test controls those edges before the recursion adds spectra.
* **Entanglement.** Boolean moment restrictions supply rank lower bounds. Local distributions hide the satisfying assignment while specifying a whole positive operator. The proof checks positivity explicitly and gives a replacement for inconsistent data. A block version of the restriction argument handles repeated copies.

## Scope

The entropy results allow arbitrary finite local dimensions and take closed conic hulls at the source. The compact section and maximum may require limits. The exact two-row closedness classification remains unresolved here. The coding theorems concern finite attainment at a known limiting rate. The matching algorithm has a structural hypothesis and an exponent depending on its parameters. The entanglement reduction is polynomial at fixed gap parameter, with inverse-polynomial metric separation for one copy. Its growing-gap statement uses larger reductions.
