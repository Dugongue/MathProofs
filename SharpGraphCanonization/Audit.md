# Deterministic graph canonization · Corrections and supplementary proofs

For a simple undirected graph on $`n`$ vertices excluding a subdivision of $`K_h`$, $`h\ge3`$, the proposed bound for a deterministic canonical labeled copy and the full labeling coset is

```math
 2^{O(\log^2(h+2))}(n+2)^{O(1)}.
```

The exponent of $`n+2`$ is absolute. The parameter need not be supplied. The labeling coset gives one labeling and generators of the full automorphism group. The same argument for maximum degree $`d`$ gives $`2^{O(\log^2(d+2))}(n+2)^{O(1)}`$.

This supplement amends the [original proof](README.md) and its use of the [earlier reductions](../FixedParameterCanonization/README.md). Where a convention differs, use the version here. These are informal mathematical arguments. They rely on the stated results of the [cited manuscripts](Sources.md), including the versions of Ye, Chu and Lin (YCL), Ye, Chu and Zhang (YCZ), and Liston listed there. No independent verification of those manuscripts or formal verification of the composite theorem is claimed.

## Corrections

1. **Ordered matrix models.** In [Letters, Unit models](Letters.md), the deterministic replacement for Qiao and Sun, Theorem 3.4, needs a common center-field identification. An arbitrary simple-algebra decomposition can introduce a Frobenius twist. Apply the construction in [Unit models](UnitModels.md) to the ordered multiplication constants. It gives identical output matrices for conjugate ordered input bases. Use the same convention in [Paths](Paths.md), [Synchronization](Synchronization.md) and the span choices in [Heavy](Heavy.md).
2. **One continuation per restriction chain.** For a nonfixed singleton rectangle or exceptional path pair on the unchanged normalized group, ask for a proper restriction only. End the containing restriction with that answer. Only the outer exact caller continues on the smaller group. This is needed for the contracted-chain count in [Letters](Letters.md). The [distinction between the two calls](UnitModels.md) also explains why simultaneous corrections in a radical layer preserve the first residue.
3. **Widths and exits.** When passing to the accumulated passive positions in [Heavy](Heavy.md), let their number be $`s'`$ and replace $`r`$ in the small-section invocation by $`r_*=\max(r,\lceil\log_2(s'+2)\rceil)`$. Use $`t=\lceil r_*^{1/8}\rceil`$ there. Total width bounds give $`s'=O(W)`$ and $`W\le sr`$ for the original $`s`$ positions, so $`r_*=O(r)`$. The low-mass enumeration occurs at exit from each kind of tree. The number of exits on a path is at most two. See [Named factors](NamedFactors.md) for the proof and the Sylow calculation.
4. **Scalar recovery.** In [Combine, Two scalar choices](Combine.md), if the current vector is $`\gamma e`$ and the line stabilizer character has order $`b`$, its multipliers are the $`b`$-th roots of unity. The attainable **coefficients** are the $`b`$-th roots of $`\gamma^b`$. If $`\delta`$ is the chosen coefficient, lift $`\delta/\gamma`$ in the actual line stabilizer and take the full kernel. The representative in the projective cover alone does not determine the answer.

## Dependency order and cost

* The [regular-fiber proof](StringTransfer.md) uses halving on two axes and the short-list construction. Its local bound $`2^{O(k)}(LN)^{O(1)}`$ is independent of both the sharp string theorem and Liston's theorem. Here $`k`$ is the number of positions and $`L`$ bounds each local group order.
* With this table bound, [Letters](Letters.md) and [Unit models](UnitModels.md) give the two-unit calculation used by [Light](Light.md). [Moving batches](MovingBatches.md) proves the actual subgroup pullback and the per-path charge, including the effect of cuts through small alternating factors.
* [Heavy](Heavy.md) and [Named factors](NamedFactors.md) give the named calculation. [Combine](Combine.md) then yields the individual vector algorithm with all labels under any subgroup of the location stabilizer. Its internal tables consume local time only.
* [String transfer](StringTransfer.md) supplies the counting details for [Theorem 5.8](../FixedParameterCanonization/Recursion.md#thm-fast). The general string result of [Liston, Theorem 2](Sources.md#liston) is used at the leaf where the proposed permutation degree is polynomial in $`d+2`$. The proof never applies that estimate directly on the original graph with an unbounded dependence on $`n`$ in the exponent.
* [Graph transfer](GraphTransfer.md) gives a second proof of the nonmodular vector step after the string and two-sided results. It replaces the permutation-source estimate by YCZ Lemma B.3 and uses only light positions at that step. It then checks incidence moments, simultaneous boundary marks and the kernel of the action on the core.

The final reduction uses $`t=b^5`$ with $`b=O(h)`$. The number of pieces and core trials is polynomial in $`n+2`$, and children are solved once. Substitution in [Theorem 7.9](../FixedParameterCanonization/Graphs.md#thm-graph) therefore gives the displayed bound without the optional cubic refinement.
