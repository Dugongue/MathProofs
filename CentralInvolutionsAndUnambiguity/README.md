# Central involutions, index-24 kernels and unambiguous isomorphism

These are informal mathematical proofs. They give exact encodings and sufficient tests. Unrestricted membership of graph isomorphism (GI), ordinary tensor isomorphism (TI) and special-linear tensor isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$ remains open here. No priority or formal verification is claimed.

Use dense three-tensors over an explicitly presented common finite field with three named slots, and impose determinant one in each slot in the special problem. The nine chapters use polynomial time in the explicit bit length, with constants fixed as indicated. Group inputs are short presentations. The constructions prove finiteness of the groups they produce, without enumerating their elements.

## Two ways to recover a unique certificate under checkable conditions

1. **Restrict linear spaces.** For the graph or tensor equations form a space of truncated moments. The dimension lost when restricting by one degree gives a bound on the number of initial probes required. After restriction becomes injective, the remaining branches split into eigenspaces whose total dimension cannot grow. For tensors we remove the ubiquitous scalar multiplicity by using the effective tensor-product map. A computable condition on the source alone gives both polarities for both tensor problems in arbitrary characteristic. The test does not assume a unique maximum.
2. **Recover a translation.** For a verifier with an always unique maximum, make two sets of kernels whose counts differ by its output bit. A single translation pairs the smaller set with its image and reveals the whole winning certificate. Every wrong translation matches an exponentially small fraction. The stabilizer of a filtered space of explicit equations is computable by linear algebra. Whenever this finds a nonzero translation on the full product of score rows, it recovers the winner with no guess about its optimality. A separate sufficient test needs just one derived linear constraint on certain mask bits.

The second argument applies to GI. For the tensor problems it takes as a premise a polynomial-range unique maximum presentation $M$, where only the highest occupied row must have exactly one witness. The existence of a translation does not ensure that a fixed degree of the filtered calculation will detect it.

## Guide

| Chapter | Main result |
|---|---|
| [Kernels](Kernels.md) | One accepting word per index-24 normal subgroup, with prescribed wire bits recorded by central elements. Exact identification with liftable alternating-group quotients. |
| [Bias](Bias.md) | A single known-size population has one heavy pattern and one light pattern, and all other patterns have equal size. Exact promise-SPP classification and a simultaneous encoding of adaptive transcripts. |
| [Periods](Periods.md) | An exponentially separated translation for the winning certificate, a mask criterion and a promise characterization. |
| [Translation](Translation.md) | A deterministic transporter algorithm for filtered additive actions on spaces of equations. |
| [Restriction](Restriction.md) | Dimension and probe bounds, graph self-comparison, and effective tensor maps with special-linear lift tests. |
| [Spectrum](Spectrum.md) | A Boolean moment pencil has exactly $\binom cr$ rank-$r$ points through an explicit rank range when there are $c$ solutions. Each such point decodes into a subset of solutions. |
| [Conjugacy](Conjugacy.md) | The number of conjugacy classes moved by one central involution encodes an entire marked rank distribution in base $4^j$. |
| [Dimension](Dimension.md) | On the matched pairs the fraction of group order on a logarithmic scale detected by index-24 quotients can be forced arbitrarily close to zero or one according to the answer. |
| [Emptiness](Emptiness.md) | Unique negative tests only above the winner and soundness at the winner suffice. The universal promise version has hierarchy and exact path-count consequences. |

## What this implies for hypothetical placements

For $L$ in SPP a signed gap of one always has the group formulation in [Bias](Bias.md). This applies unconditionally to [GI](https://doi.org/10.1016/j.ic.2006.02.002) and under $M$ to each tensor problem. A single unsigned count equal to the membership indicator exists exactly when $L$ is in UP, by [Kernels](Kernels.md). This separates representation of the gap from recovery of a unique witness.

If even one polarity is missing for one of these problems, neither polarity can hold for its two-flag incidence family. Conversely a single polarity on that family supplies both for the original problem. In particular the special-linear family suffices for ordinary TI as well. Add one unused coordinate in each slot. Any ordinary comparison extends with compensating determinants, and a comparison of padded tensors identifies their intrinsic contraction supports. Extending the resulting support isomorphisms over complements gives an ordinary comparison in the original format. This works for nonconcise tensors too.

The criteria do not eliminate a hypothetical placement without a proof of the relevant coverage or verifier property. A universal one-sided verifier for the near-half promise would have the much stronger consequence $\mathsf{SPP}=\mathsf{UP}=\mathsf{coUP}$. For a narrower objective one may work only with the labelled isomorphism families.

