# Two queries for a permanent

Use the [square construction](product.md). At any depth d the number of winning sequences stopped at first success has the form

    C(n,q,k,d) permanent(A).

Indeed, label the forced three-move chains by their column. Between two perfect matchings replace the source and relay of each chain by those in the corresponding chain of the other matching. Each source is used once, each relay starts at q−1 and receives once, and each column has a unique chain. Legality at all initial segments is therefore preserved. The layer-zero entry choices, subsequent carries and their interleaving are unchanged. This bijection proves that the multiplier is independent of the matching, and a common route proves positivity.

Pad by an identity block to the next power of q, preserving the permanent. Use d equal to the exponent, giving demand one. Divide the count by the count on an identity matrix of the padded order. The padded order is less than q times the initial order. In ordinary pebbling this yields two single-pebble queries on the same bipartite square. For fixed q and k the construction is polynomial in matrix order. For the executable ordinary route, use pebbling.square with depth set to d.

## Weighted permutations

At depth zero label each source-to-relay step with its matrix variable. Sum the products of the labels over winning sequences and divide by (3n)! / 6^n. The result is the permanent polynomial restricted to the allowed entries. A schedule determines its permutation, so weighting each sequence also by the product of f(length) over the permutation cycles recovers a cycle-weighted permanent. This additional statistic requires reading the chosen permutation.

## Prescribed margins

At depth zero remove the column preloads, put q times a_i at each row source and require b_j at each column simultaneously. Assume nonnegative integer margins with equal totals. Give column pebbles face value and every other pile its rounded-down value as before. A column departure loses value. Every other arrival outside the columns must consume a residue q−1. Only allowed relays have those residues and each can receive once. Each source thus supplies a_i distinct relays, and every activated relay must supply its own column. This is precisely a binary submatrix supported on A with the specified margins. Conversely each such matrix gives a legal routing by sending through its selected relays. The correspondence is bijective on move multisets.
