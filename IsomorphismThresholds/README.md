# Binary thresholds for isomorphisms and tuple orbits

AI-assisted informal proofs. All reductions here are deterministic polynomial-time many-one reductions. Graphs may have vertex colors, with a common palette across each comparison.

## Theorem

For positive $K$ in binary, each of the following problems is equivalent to ordinary graph isomorphism.

* Decide whether $|\operatorname{Iso}(X,Y)|\ge K$.
* Given one graph $X$ and an ordered tuple $a$ of its vertices, decide whether $|\operatorname{Aut}(X)a|\ge K$. The action is simultaneous on all entries.

The second problem is already GI-hard for a one-entry tuple and $K=2$. Taking a tuple listing all vertices gives the upper bound $[|\operatorname{Aut}(X)|\ge K]\le_m^p\mathrm{GI}$. This last restriction is used only for an upper bound.

The strict lower tails of the two displayed problems are each equivalent to graph nonisomorphism. In particular unambiguous verification of either upper tail is equivalent to GI in UP. Unambiguous verification of either strict lower tail is equivalent to GI in UP and coUP jointly by the [least isomorphism argument](../GraphIsomorphismAndOrderBits/Order.md).

## Proof map

The orbit-stabilizer formula expresses the answer as a product of row counts of positive GI tests. Exact arithmetic on these counts is easy with negations. The issue for a single GI question is eliminating those negations without knowing any counts.

* [Recovering negations near the threshold](Boundary.md) gives a monotone logarithmic-depth construction. A coarse estimate determines which side wins except on a narrow interval. Within that interval removing one true bit has a detectable effect.
* [Products and graph applications](Applications.md) applies the construction to orbit sizes, including exact comparisons near equality.

No threshold certificate is constructed here independently of GI. A reduction of a lower bound to GI does not supply the unique negative certificates needed in the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md).
