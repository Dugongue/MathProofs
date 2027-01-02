# Equal integral measurements and incomparable tensor networks

These are written proofs for independent review. They concern finite tensors and exact measurements. The four arguments can be read independently.

* [Degeneration to products of shared labels](Catalysts.md) removes any finite returned tensor for an arbitrary complex source and a shared-label target of the same natural format. It includes the matrix multiplication tensor as target.
* [Local recovery of Gaussian prices](Prices.md) gives a minimal set of matching perturbations, the sharp order of derivatives for uniform networks, and the size of a largest family with identical data.
* [Centered residues](Residues.md) gives the sharp simultaneous rank gain on every cut, and a symmetric construction that increases every spectral point at once.
* [An aggregate adelic measurement](Smith.md) recovers the full Smith list from rank and a single exact scalar at reduced rational scale $a/b$ precisely through rank $2^a$.

The starting measurements are the [Gaussian cut integral](https://arithmetictensorgeometry.org/wiki/gaussian-cut-formula), [local matrix values](https://arithmetictensorgeometry.org/wiki/local-measurement) and the [centered residue test](https://arithmetictensorgeometry.org/wiki/admissible-price). The next theorem puts them on the same family.

## Simultaneous separation

Fix odd $k\ge3$. For all sufficiently large $n$ there is a family of

$$
 2^{\binom nk-\frac12\binom n{k-1}\log_2 n+O_k(n^{k-1})}
$$

distinct simple $k$-uniform shared-bit products $H$ on $n$ labelled sites. For each sufficiently large precision $a$ depending on $n$, one can choose a common integral tensor $D_a$ such that the inputs $H\boxtimes D_a$ and their centered residues modulo $2^a$ satisfy all the following properties.

1. Within the input family, every cut has the same full integral Smith data across members. This holds again within the output family. Consequently each family agrees on all aggregate measurements of those flattenings at every scale, and on every Gaussian integral of its log cut ranks.
2. Every output is nonzero of Frobenius norm below $2^{a-1}$. Every cut on every member gains a factor $(2+o(1))a/\log_2 a$ in rank as $a\to\infty$ at fixed $n$. This leading constant is best possible.
3. Within either family, distinct members are incomparable by complex degeneration, even at every common positive power with any common nonzero finite tensor returned.

Alternatively one may replace the second assertion's rank gain by a simultaneous gain of order $a/\log a$ for **every** normalized rational spectral point, with constants depending on $n$. In this version $D_a$ has rank one.

**Proof.** Take the largest family at $s=k-1$ in [the counting theorem](Prices.md). All its cut ranks are equal, and singleton ranks give identical local dimensions. Across each cut a crossing bit contributes an identity matrix of size two, while a noncrossing bit contributes a primitive integral row or column. Each primitive vector can be taken to a coordinate vector by an integral unimodular transformation. Tensoring these transformations shows that the flattening of $H$ is integrally equivalent to an identity block of its cut rank with zero padding.

Choose $D_a$ by the connected graph construction in [the residue theorem](Residues.md), or by its symmetric construction for the alternative. Since the entries of $H$ are zero or one, reduction gives $H\boxtimes R_aD_a$ exactly. Its norm is $\|H\|_F\,o(2^a)$, uniformly for this fixed finite family. Each input flattening is integrally equivalent to as many copies of the corresponding flattening of $D_a$ as the cut rank of $H$, with zero padding. The same applies to $R_aD_a$. Thus all elementary divisors, hence all Smith lists, agree within each family. This includes every simultaneous encoding in [the scalar theorem](Smith.md) with common multiplicities. Rank ratios, and in the alternative the spectral ratios, are unchanged by the common product with each individual $H$.

Finally a comparison between two amplified members at power $m$ would compare the two underlying bit products at that power with the prescribed auxiliary tensor enlarged by $D_a^{\boxtimes m}$ or $(R_aD_a)^{\boxtimes m}$. Each is nonzero. This contradicts the incomparability in [the price theorem](Prices.md), which uses [cancellation at a shared-label target](Catalysts.md).

Equality of Gaussian cut integrals here refers to the explicit integral of the cut data. No identification with every spectral functional on the amplified tensors is assumed.
